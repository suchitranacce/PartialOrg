global class LoadATL {      
    global Id RecordId {get;set;} 
    //
    webservice static void LoadATLMet(Id JobId)
    {
        //Id RecordId  = ApexPages.currentPage().getParameters().get('id');
        list<Account_Territory_Alignment__c> ATLReclst = new list<Account_Territory_Alignment__c>();
        list<Id> JobActDet = new list<Id>();
        Account_Territory_Alignment__c atlToAdd;
        Schema.SObjectField ExternalId = Account_Territory_Alignment__c.Fields.External_ID__c;//change
        List<Database.Error> saveErrors = new List<Database.Error>();//change
        
        list<Account_Territory_Preview__c> ATLPrevlst = [select id,name,Account__c,Territory_To_Add__c,ATL_Job_Detail__c from Account_Territory_Preview__c where ATL_Job_Detail__c =:JobId];
        for (Account_Territory_Preview__c ATLPrev: ATLPrevlst){
            atlToAdd = new Account_Territory_Alignment__c();
            atlToAdd.Account__c = ATLPrev.Account__c;
            atlToAdd.External_Id__c = ATLPrev.Account__c;
            atlToAdd.Territory_To_Add__c =  ATLPrev.Territory_To_Add__c;                        
            ATLReclst.add(atlToAdd);
        }
        system.debug('ATL Rec Details:' + ATLReclst);   
        //upsert ATLReclst;
        //List<Database.upsertResult>  lstUpsertList = new List<Database.upsertResult>();
        //              lstUpsertList.addall(Database.upsert(ATLReclst,ExternalId,false));
        
        Database.UpsertResult[] results = Database.upsert(ATLReclst,ExternalId,false);
        
        for(Integer index = 0, size = results.size(); index < size; index++) {
            if(results[index].isSuccess()) {
                JobActDet.add(ATLReclst[index].Account__c);        
            }
            else
                saveErrors.addAll(results[index].getErrors());
        }
        
        system.debug('ATL Rec upserted:' +JobActDet);
        //Update ATL Prev Rec Status
        
        List<Account_Territory_Preview__c> AccPrevRec = [select id,name,Account__c,Territory_To_Add__c,ATL_Job_Detail__c,Status__c from Account_Territory_Preview__c where ATL_Job_Detail__c =:JobId];
        List<Account_Territory_Preview__c> AccPrevUpdate = new List<Account_Territory_Preview__c>();
        
        for(Account_Territory_Preview__c AccPrev1:AccPrevRec){
            if(JobActDet.contains(AccPrev1.Account__c)){
                system.debug('ATLPrev to acc entered');
                AccPrev1.Status__c = 'Processed';
            }
            else
            {
                AccPrev1.Status__c = 'Rejected';                      
            }
            AccPrevUpdate.add(AccPrev1);
        }
        
        system.debug('ATLPrev to be Updated:' +AccPrevUpdate);
        
        if(!AccPrevUpdate.isEmpty()){
            update AccPrevUpdate;
        }
        
        //Update ATL Job Details
        if(saveErrors.isEmpty()){
            ATL_Job_Detail__c UpdJob = [select id,name,Status__c,Error__c from ATL_Job_Detail__c where id=:JobId];
            
            UpdJob.Status__c = 'Reviewed and Loaded Successfully';
            UpdJob.Error__c = ATLReclst.size() +' ATL records are loaded successfully' + ' Out Of' + ATLPrevlst.size() + ' Preview Records';
            update UpdJob;
            
        }
        //Update Account Details as processed        
        List<Account> AccReclst = [select id,Territory_Processed__c From account where Id in :JobActDet and Territory_Processed__c = false];
        List<Account> AccUpdate = new List<Account>();
        
        for(Account AccRec:AccReclst){
            system.debug('Account to be processed');
            AccRec.Territory_Processed__c = true;
            AccUpdate.add(AccRec);
        }
        
        if(!AccUpdate.isEmpty()){
            update AccUpdate;
        }    
                
    }
}