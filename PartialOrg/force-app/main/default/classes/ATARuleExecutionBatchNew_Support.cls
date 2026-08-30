global class ATARuleExecutionBatchNew_Support implements Database.Batchable<sObject>
{
    
    public String RuleType;
    public String RuleCategory;
    public String RuleTerrList;
    public String Address_filter_Logic;
    public String Account_filter_logic;
    
    
    
    public ATARuleExecutionBatchNew_Support(String RuleType,String RuleCategory,String RuleTerrList,String Address_filter_Logic,String Account_filter_logic){
        this.RuleType=RuleType;
        this.RuleCategory=RuleCategory;
        this.RuleTerrList=RuleTerrList;
        this.Address_filter_Logic=Address_filter_Logic;
        this.Account_filter_logic=Account_filter_logic;
        
    }
    
    global Database.QueryLocator start(Database.BatchableContext BC)
    {  
        
        //For every Rule, Fetch the Account to update category and Territory List
        String Query;
        List<Account> AccUpdate = new List<Account>(); 
        List<Id> Actlist =  new List<Id>();
        if (Address_filter_Logic != null)
        {
            String AddrQuery = 'select id,name,ZipCode__c,Account__c,Account__r.Id,Account__r.Specialty__c from Address where ';
            String AddrSOQL = Address_filter_Logic;
            String AcntSOQL = Account_filter_logic;
            String Endclause;
            if (RuleType =='Base')
                Endclause = ' and Account__r.Territory_Processed__c = false LIMIT 49999';
            
            if (RuleType =='Hierarchy')
                Endclause = ' and Account__r.Hierarchy_Processed__c = false LIMIT 49999';
            
            Query = AddrQuery + AddrSOQL + ' And ' + AcntSOQL + Endclause;
            
            system.debug('Acct Details: '+ Query); 
            List<Schema.Address> AddrLst = Database.query(Query);
            
            system.debug('Acct Details: '+ AddrLst);
            
            
            for(Schema.Address accountCatA : AddrLst){
                Actlist.add(accountCatA.Account__c);
            }
            
        }
        else
        {
            String AcctQuery = 'select id,name,Specialty_1_vod__c,Category__c from Account where ';
            String AcntSOQL = Account_filter_logic;
            String AcntSOQLMod;
            String Endclause1;
            if(AcntSOQL != null)
                AcntSOQLMod = AcntSOQL.remove('Account_vod__r.');
            if (RuleType =='Base')
                Endclause1 = ' and Territory_Processed__c = false LIMIT 49999';
            
            if (RuleType =='Hierarchy')
                Endclause1 = ' and Hierarchy_Processed__c = false LIMIT 49999';
            
            Query = AcctQuery + AcntSOQLMod + Endclause1;    
            system.debug('Acct DetailsMod: '+ Query); 
            
            List<Account> AcctLst = Database.query(Query);
            
            system.debug('Acct Details: '+ AcctLst);
            for(Account accountCatA : AcctLst){
                Actlist.add(accountCatA.Id);
            }
        }
        
        system.debug('Account size of the Rule is: ' + Actlist.size());
        // collect the batches of records or objects to be passed to execute
        /*
        if (RuleType =='Base') 			
            return Database.getQueryLocator([select id,Category__c,Rule_Territory_List__c,Hierarchy__c,Rule_Hierarchy_Territory_List__c  From account where Id IN :Actlist and Territory_Processed__c = false]);
        
        if (RuleType =='Hierarchy')
            return Database.getQueryLocator([select id,Category__c,Rule_Territory_List__c,Hierarchy__c,Rule_Hierarchy_Territory_List__c  From account where Id IN :Actlist and Hierarchy_Processed__c = false]);			
        
        */
            
        return Database.getQueryLocator([select id,Category__c,Rule_Territory_List__c,Hierarchy__c,Rule_Hierarchy_Territory_List__c  From account where Id IN :Actlist]);
    }
    
    
    
    
    global void execute(Database.BatchableContext BC, List<Account> scope)
    {
        try{  
            List<Account> AccUpdate = new List<Account>(); 
            
            for(Account Acc1 : scope){
                
                if(RuleType == 'Base' && RuleTerrList != null){
                    
                    Acc1.Category__c = RuleCategory; 
                    
                    if(acc1.Rule_Territory_List__c != null){
                        String Terrlst = acc1.Rule_Territory_List__c + RuleTerrList;
                        list<String> ExistTerritories = Terrlst.split(';');
                        Set<String> addTerritories =  new Set<String>(ExistTerritories);				
                        String FinalTerrlst = String.join(addTerritories, ';') + ';';
                        
                        system.debug('Terrlist Details: '+ FinalTerrlst);
                        acc1.Rule_Territory_List__c = FinalTerrlst;//It can have duplicate values
                        
                    }
                    else
                        acc1.Rule_Territory_List__c =   RuleTerrList + ';'; 
                    
                    
                    AccUpdate.add(acc1);
                    
                }
                
                if (RuleType =='Hierarchy' && RuleTerrList != null){
                    //Update Account Heirarchy and Heirarchy Territory List
                    acc1.Hierarchy__c = RuleCategory;
                    
                    
                    if(acc1.Rule_Hierarchy_Territory_List__c != null){
                        String Terrlst = acc1.Rule_Hierarchy_Territory_List__c + RuleTerrList;
                        String[] addTerritories = Terrlst.split(';');					
                        String FinalTerrlst = String.join(addTerritories, ';');
                        
                        system.debug('Terrlist Details: '+ FinalTerrlst);
                        acc1.Rule_Hierarchy_Territory_List__c = FinalTerrlst;//It can have duplicate values
                    }
                        
                        else
                            acc1.Rule_Hierarchy_Territory_List__c =   RuleTerrList + ';';
                        
                        
                        AccUpdate.add(acc1);
                        
                    }
                    
                }
                
                system.debug('AccUpdate size: '+ AccUpdate.size());
                
                if(!AccUpdate.isEmpty()){
                    update AccUpdate;
                }
                
                
            }
            
                        
            catch(exception e){
                Error_Log__c errorLog = new Error_Log__c();
                errorLog.Error_Details__c = e.getMessage();
                errorLog.Specialty__c = 'ATLRuleExecutionBatch';
                insert errorLog;
            }
        }
        
        global void finish(Database.BatchableContext BC) {
            // execute any post-processing operations
            
            
            //Initiate Batch Process if any eligible Account for ATA   
            /*
if(RuleType == 'Base' ){
list<Account> Actlist = [SELECT Id,Category__c FROM Account where Category__c != null and Territory_Processed__c = false];
// call batch class to process ATA

if(Actlist.size() > 0){
ATAGeneratorNewBatch ATAG = new ATAGeneratorNewBatch();
Database.executeBatch(ATAG, 25);
}
}

if(RuleType == 'Hierarchy' ){
list<Account> Actlist = [SELECT Id,Category__c FROM Account where Hierarchy__c != null and Hierarchy_Processed__c = false];
// call batch class to process ATA

if(Actlist.size() > 0){
ATAGeneratorNewBatch ATAG = new ATAGeneratorNewBatch();
Database.executeBatch(ATAG, 25);
}
}


*/
            
        }
    }