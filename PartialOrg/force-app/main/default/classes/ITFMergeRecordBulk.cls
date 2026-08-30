global class ITFMergeRecordBulk implements Database.Batchable<sObject>
{
    
    global Database.QueryLocator start(Database.BatchableContext BC)
    {   return Database.getQueryLocator([SELECT Duplicate_Record_Id1__c,Id,Master_Record_Id__c,Name,Object_Name__c,Status__c FROM Merge_Record__c where Status__c='Pending']);
    }
    
    global void execute(Database.BatchableContext BC, List<Merge_Record__c> scope)
    {
        try{  
            List<Merge_Record__c> AccUpdate = new List<Merge_Record__c>(); 
            
            for(Merge_Record__c Acc1 : scope){
                
                Account MasterAcc = [select id,name from Account where id =: Acc1.Master_Record_Id__c];
                Account DupAcc = [select id,name from Account where id =: Acc1.Duplicate_Record_Id1__c];
                
                Database.MergeResult results = Database.merge(masteracc, dupacc, false);
                
                
                
                system.debug('***results merged**'+results);
                
               
                    if (results.isSuccess()) {
                        System.debug('Master record ID: ' + results.getId());
                        Acc1.Status__c = 'Success';
                        AccUpdate.add(Acc1);
                         System.debug('IDs of merged records: ' + results.getId());               
                        
                    }
                    else {
                        for(Database.Error err : results.getErrors()) {
                            
                            System.debug(err.getMessage());
                            Acc1.Status__c = 'Failed';
                            AccUpdate.add(Acc1);
                        }
                    }
                    
                
                
            }
            if(AccUpdate.size() > 0)
                update(AccUpdate);    
            
        }
        catch(exception e){
           
             System.debug(e.getMessage());
           
        }
    }
    
    global void finish(Database.BatchableContext BC) {
        // execute any post-processing operations
        
    }
}