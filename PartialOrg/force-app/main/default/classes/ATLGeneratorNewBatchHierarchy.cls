global class ATLGeneratorNewBatchHierarchy implements Database.Batchable<SObject>{
    public Database.QueryLocator start(Database.BatchableContext bc) {
        // collect the batches of records or objects to be passed to execute
        return Database.getQueryLocator([SELECT Id,Hierarchy__c FROM Account where Hierarchy__c != null and Hierarchy_Processed__c = false]);
    }
    public void execute(Database.BatchableContext bc, List<SObject> records){
        Try{
            /*
            //AssignHCP
            Map<String,String> parentATLMappings = new Map<String,String>();
            for(Account_Territory_Loader_vod__c parentATL : [SELECT Account_vod__c,Territory_vod__c,Territory_To_Add_vod__c FROM Account_Territory_Loader_vod__c where account_vod__c in (SELECT Parent_Account_vod__c FROM Child_Account_vod__c where Child_Account_vod__r.Hierarchy__c = 'Assign_HCP')]){
                parentATLMappings.put(parentATL.Account_vod__c,parentATL.Territory_vod__c);
            }
            
            //AssignHCO
            Map<String,String> childATLMappings = new Map<String,String>();
            for(Account_Territory_Loader_vod__c childATL : [SELECT Account_vod__c,Territory_vod__c,Territory_To_Add_vod__c FROM Account_Territory_Loader_vod__c where account_vod__c in (SELECT Child_Account_vod__c FROM Child_Account_vod__c where Parent_Account_vod__r.Hierarchy__c = 'Assign_HCO')]){
                childATLMappings.put(childATL.Account_vod__c,childATL.Territory_vod__c);
            }
            
            Map<ID, Account_Territory_Loader_vod__c> atl = new Map<ID, Account_Territory_Loader_vod__c>();
            Account_Territory_Loader_vod__c atlToAdd;
            Schema.SObjectField ExternalId = Account_Territory_Loader_vod__c.Fields.External_ID_vod__c;
            List<Database.Error> saveErrors = new List<Database.Error>();
            
            for(sObject recordItem : records){
                Account acc = (Account)recordItem;
                String accId = acc.Id;
                if(acc.Hierarchy__c == 'Assign_HCP'){
                    String Query1 = 'SELECT Child_Account_vod__c,Parent_Account_vod__c FROM Child_Account_vod__c where Child_Account_vod__c =:accId';
                    String Query2 = '';
                    String Act_Query = Query1 + Query2;
                    
                    list<Child_Account_vod__c> Act = Database.query(Act_Query);
                    if(Act.size() > 0){
                        for(Child_Account_vod__c accountCatD : Act){
                            if(parentATLMappings.containsKey(accountCatD.Parent_Account_vod__c)){
                                if(atl.containsKey(accountCatD.Child_Account_vod__c)){
                                    atlToAdd = atl.get(accountCatD.Child_Account_vod__c);                           
                                    atlToAdd.Territory_To_Add_vod__c = atlToAdd.Territory_To_Add_vod__c + parentATLMappings.get(accountCatD.Parent_Account_vod__c) + ';';                           
                                    atl.remove(accountCatD.Child_Account_vod__c);
                                    atl.put(accountCatD.Child_Account_vod__c,atlToAdd);
                                }else{
                                    atlToAdd = new Account_Territory_Loader_vod__c();
                                    atlToAdd.Account_vod__c = accountCatD.Child_Account_vod__c;
                                    atlToAdd.External_ID_vod__c = accountCatD.Child_Account_vod__c;
                                    atlToAdd.Territory_To_Add_vod__c = parentATLMappings.get(accountCatD.Parent_Account_vod__c);                        
                                    atl.put(accountCatD.Child_Account_vod__c,atlToAdd);                                       
                                }
                            }        
                        }
                    }
                    
                }
                
                if(acc.Hierarchy__c == 'Assign_HCO'){
                    String Query1 = 'SELECT Child_Account_vod__c,Parent_Account_vod__c FROM Child_Account_vod__c where Parent_Account_vod__c =:accId';
                    String Query2 = '';
                    String Act_Query = Query1 + Query2;
                    
                    list<Child_Account_vod__c> Act = Database.query(Act_Query);
                    if(Act.size() > 0){
                        for(Child_Account_vod__c accountCatE : Act){
                            if(childATLMappings.containsKey(accountCatE.Child_Account_vod__c)){
                                if(atl.containsKey(accountCatE.Parent_Account_vod__c)){
                                    atlToAdd = atl.get(accountCatE.Parent_Account_vod__c);                           
                                    atlToAdd.Territory_To_Add_vod__c = atlToAdd.Territory_To_Add_vod__c + childATLMappings.get(accountCatE.Child_Account_vod__c) + ';';                           
                                    atl.remove(accountCatE.Parent_Account_vod__c);
                                    atl.put(accountCatE.Parent_Account_vod__c,atlToAdd);
                                }else{
                                    atlToAdd = new Account_Territory_Loader_vod__c();
                                    atlToAdd.Account_vod__c = accountCatE.Parent_Account_vod__c;
                                    atlToAdd.External_ID_vod__c = accountCatE.Parent_Account_vod__c;
                                    atlToAdd.Territory_To_Add_vod__c = childATLMappings.get(accountCatE.Child_Account_vod__c);                        
                                    atl.put(accountCatE.Parent_Account_vod__c,atlToAdd);                                       
                                }
                            }        
                        }
                    }
                    
                }
            }
            
            if(!atl.isEmpty()){
                //New Code Manikanta  
                List<Database.upsertResult>  lstUpsertList = new List<Database.upsertResult>();
                lstUpsertList.addall(Database.upsert(atl.values(),ExternalId,false));
                for(Database.UpsertResult upsertOpertion : lstUpsertList){
                    if(!upsertOpertion.isSuccess()){
                        saveErrors.addAll(upsertOpertion.getErrors());
                    }
                }
                if(!saveErrors.isEmpty()){
                    List<Error_Log__c> errorList = new List<Error_Log__c>();
                    for(Database.Error err : saveErrors){
                        Error_Log__c errorLog = new Error_Log__c();
                        errorLog.Error_Details__c=err.getMessage();
                        errorLog.Specialty__c = 'ATLGeneratorNewBatchHierarchy Upsert Operation';
                        errorList.add(errorLog);
                    }
                    if(!errorList.isEmpty()){
                        insert errorList;
                    }
                }
                List<Account> AccUpdate = new List<Account>();
                for(sObject recordItem : records){
                    Account acc1 = (Account)recordItem;
                    if(atl.containsKey(acc1.id)){
                        acc1.Hierarchy_Processed__c = true;
                        AccUpdate.add(acc1);
                    }
                }
                if(!AccUpdate.isEmpty()){
                    update AccUpdate;
                }
                
            } 
            */
            
        }catch(exception e){
            Error_Log__c errorLog = new Error_Log__c();
            errorLog.Error_Details__c = e.getMessage();
            errorLog.Specialty__c = 'ATLGeneratorNewBatchHierarchy';
            insert errorLog;
        }
        
    }
    public void finish(Database.BatchableContext bc){
        // execute any post-processing operations
        // 
    }
}