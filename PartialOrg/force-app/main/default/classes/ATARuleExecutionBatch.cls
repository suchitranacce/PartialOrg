global class ATARuleExecutionBatch implements Database.Batchable<sObject>
{
    public Map<Id, String> AcctRuleType = new Map<Id, String>();
    public Map<Id, String> AcctBaseCategory = new Map<Id, String>();
    public Map<Id, String> AcctBaseTerrList = new Map<Id, String>();
    public Map<Id, String> AcctHierCategory = new Map<Id, String>();
    public Map<Id, String> AcctHierTerrList = new Map<Id, String>();
    public List<Id> AccIdsToUpdate = new List<Id>(); 
    
    global Database.QueryLocator start(Database.BatchableContext BC)
    {
        
        //Fetch the Rule details
        List<Rule__c> Rulelist = [SELECT Account_Filter_Logic__c,Account_Hierarchy_Rule__c,Account_Category__c,TerritoryList__c, Address_Filter_Logic__c,End_Date__c,Id,Name,Rule_Type__c,Start_Date__c,Status__c 
                                  FROM Rule__c  where Status__c = 'Active' and End_Date__c >= today];
        
        
        
        for(Rule__c Rule1 : Rulelist){
            
            
            //For every Rule, Fetch the Account to update category and Territory List
            String Query;
            List<Account> AccUpdate = new List<Account>(); 
            List<Id> Actlist =  new List<Id>();
            if (Rule1.Address_Filter_Logic__c != null)
            {
                String AddrQuery = 'select id,name,ZipCode__c,Account__c,Account__r.Id,Account__r.Specialty__c from Address where ';
                String AddrSOQL = Rule1.Address_Filter_Logic__c;
                String AcntSOQL = Rule1.Account_Filter_Logic__c;
                String Endclause;
                if (Rule1.Rule_Type__c =='Base')
                    Endclause = ' and Account__r.Territory_Processed__c = false LIMIT 49999';
                
                if (Rule1.Rule_Type__c =='Hierarchy')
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
                String AcntSOQL = Rule1.Account_Filter_Logic__c;
                String AcntSOQLMod;
                String Endclause1;
                if(AcntSOQL != null)
                    AcntSOQLMod = AcntSOQL.remove('Account_vod__r.');
                if (Rule1.Rule_Type__c =='Base')
                    Endclause1 = ' and Territory_Processed__c = false LIMIT 49999';
                
                if (Rule1.Rule_Type__c =='Hierarchy')
                    Endclause1 = ' and Hierarchy_Processed__c = false LIMIT 49999';
                
                Query = AcctQuery + AcntSOQLMod + Endclause1;    
                system.debug('Acct DetailsMod: '+ Query); 
                
                List<Account> AcctLst = Database.query(Query);
                
                system.debug('Acct Details: '+ AcctLst);
                for(Account accountCatA : AcctLst){
                    Actlist.add(accountCatA.Id);
                }
            }
            
            
            
            if(Actlist.size() > 0){
                List<Account> AcctListCategoryUpdate = new List<Account>();
                
                if (Rule1.Rule_Type__c =='Base') 
                    AcctListCategoryUpdate = [select id,Category__c,Rule_Territory_List__c,Hierarchy__c,Rule_Hierarchy_Territory_List__c  From account where Id IN :Actlist and Territory_Processed__c = false LIMIT 49999];
                
                if (Rule1.Rule_Type__c =='Hierarchy') 
                    AcctListCategoryUpdate = [select id,Category__c,Rule_Territory_List__c,Hierarchy__c,Rule_Hierarchy_Territory_List__c  From account where Id IN :Actlist and Hierarchy_Processed__c = false LIMIT 49999];
                
                system.debug('AcctListCategoryUpdate: '+ AcctListCategoryUpdate);
                
                for(Account acc1:AcctListCategoryUpdate){
                    if (Rule1.Rule_Type__c =='Base' && Rule1.TerritoryList__c != null){
                        //Update Account Category and Account Rule Territory List
                        // acc1.Category__c = Rule1.Account_Category__c; 
                        AcctRuleType.put(acc1.Id,'Base');
                        AcctBaseCategory.put(acc1.Id,Rule1.Account_Category__c);
                        
                        if(acc1.Rule_Territory_List__c != null){
                            String Terrlst = acc1.Rule_Territory_List__c + Rule1.TerritoryList__c;
                            list<String> ExistTerritories = Terrlst.split(';');
                            Set<String> addTerritories =  new Set<String>(ExistTerritories);				
                            String FinalTerrlst = String.join(addTerritories, ';') + ';';
                            
                            system.debug('Terrlist Details: '+ FinalTerrlst);
                            //acc1.Rule_Territory_List__c = FinalTerrlst;//It can have duplicate values
                            AcctBaseTerrList.put(acc1.Id,FinalTerrlst);
                        }
                        else
                            //acc1.Rule_Territory_List__c =   Rule1.TerritoryList__c + ';'; 
                            AcctBaseTerrList.put(acc1.Id,Rule1.TerritoryList__c + ';');
                        
                        // AccUpdate.add(acc1);
                        AccIdsToUpdate.add(acc1.id);
                    }
                    
                    if (Rule1.Rule_Type__c =='Hierarchy' && Rule1.TerritoryList__c != null){
                        //Update Account Heirarchy and Heirarchy Territory List
                        //acc1.Hierarchy__c = Rule1.Account_Hierarchy_Rule__c;
                        AcctRuleType.put(acc1.Id,'Hierarchy');
                        AcctHierCategory.put(acc1.Id,Rule1.Account_Category__c);
                        
                        if(acc1.Rule_Hierarchy_Territory_List__c != null){
                            String Terrlst = acc1.Rule_Hierarchy_Territory_List__c + Rule1.TerritoryList__c;
                            String[] addTerritories = Terrlst.split(';');					
                            String FinalTerrlst = String.join(addTerritories, ';');
                            
                            system.debug('Terrlist Details: '+ FinalTerrlst);
                            // acc1.Rule_Hierarchy_Territory_List__c = FinalTerrlst;//It can have duplicate values
                            AcctHierTerrList.put(acc1.Id,FinalTerrlst);
                        }
                        else
                            // acc1.Rule_Hierarchy_Territory_List__c =   Rule1.TerritoryList__c + ';';
                            AcctHierTerrList.put(acc1.Id,Rule1.TerritoryList__c + ';');
                        
                        // AccUpdate.add(acc1);
                        AccIdsToUpdate.add(acc1.id);
                    }
                    
                    
                }
            }
            
            system.debug('AcctRuleType Details: '+ AcctRuleType);
            system.debug('AcctBaseCategory Details: '+ AcctBaseCategory);
            system.debug('AcctBaseTerrList Details: '+ AcctBaseTerrList);
            system.debug('AcctHierCategory Details: '+ AcctHierCategory);
            system.debug('AcctHierTerrList Details: '+ AcctHierTerrList);
            
        }
        
        // collect the batches of records or objects to be passed to execute
        return Database.getQueryLocator([select id,Category__c,Rule_Territory_List__c,Hierarchy__c,Rule_Hierarchy_Territory_List__c  From account where Id IN :AccIdsToUpdate]);
    }
    
    global void execute(Database.BatchableContext BC, List<Account> scope)
    {
        try{  
             List<Account> AccUpdate = new List<Account>(); 
            for(Account Acc1 : scope){
               
                
                if(AcctRuleType.get(Acc1.id) == 'Base'){
                    
                    acc1.Category__c = AcctBaseCategory.get(Acc1.id); 
                    acc1.Rule_Territory_List__c = AcctBaseTerrList.get(Acc1.id); 
                    
                    
                }
                
                if(AcctRuleType.get(Acc1.id) == 'Hierarchy'){
                    
                    acc1.Hierarchy__c = AcctHierCategory.get(Acc1.id); 
                    acc1.Rule_Hierarchy_Territory_List__c = AcctHierTerrList.get(Acc1.id); 
                    
                    
                }
                
                AccUpdate.add(Acc1);
                
            }
            
            system.debug('AccUpdate size: '+ AccUpdate.size());
            
            if(!AccUpdate.isEmpty()){
                update AccUpdate;
            }
            
            //Initiate Batch Process if any eligible Account for ATA   
        /*
            list<Account> Actlist = [SELECT Id,Category__c FROM Account where Category__c != null and Territory_Processed__c = false];
            // call batch class to process ATA
            
            if(Actlist.size() > 0){
                ATAGeneratorNewBatch ATAG = new ATAGeneratorNewBatch();
                Database.executeBatch(ATAG, 25);
            }
            
           
         */
            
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
    //
}
}