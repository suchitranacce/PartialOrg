global class ATAGeneratorNewBatch implements Database.Batchable<SObject>, Database.Stateful{
    
    public Id JobId {set;get;}
    public string JobStatus;
    public list<string> JobError = new list<string>();
    public List<ATL_Job_Detail__c> JobDetails {set;get;}
    global Integer RecordSize = 0;
    
    
    public Database.QueryLocator start(Database.BatchableContext bc) {
        
        
        ATL_Job_Detail__c SubmittedJob = new ATL_Job_Detail__c(Job_Category__c ='AllRuleExecution',Status__c='In Progress',Country__c ='',Product_Metrics_Check__c ='');
        insert SubmittedJob;
        JobId = SubmittedJob.id;
        
        system.debug('JobId: '+ JobId);
        
        // collect the batches of records or objects to be passed to execute
        return Database.getQueryLocator([SELECT Id,Category__c FROM Account where Category__c !=null  and Territory_Processed__c = false]);
        
    }
    public void execute(Database.BatchableContext bc, List<SObject> records){
        
        // process each batch of records
        Try{
            //Geo Speciality Territory
            Map<String,List<String>> mappingsGS = new Map<String,List<String>>();
            Map<String,List<String>> mappings2GS = new Map<String,List<String>>();
            String oldSpecialityGS = '';
            String detailsGS = '';        
            List<String> toAppendGS = new List<String>();
            // RecordSize = RecordSize + records.size();
            
            System.debug('RecordSize1 in Execute: '+ records.size());
            
            System.debug('RecordSize in Execute: '+ RecordSize);
            
            //Geo Speciality Record query
            String GQuery1GS = 'SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where recordtype.name = \'Geo_speciality\' and zip_from__c != null and zip_to__c != null and Zip__c = null';
            String GQuery2GS = '';
            String Geo_Spc_QueryGS = GQuery1GS + GQuery2GS + ' order by Specialty__c';
            
            list<Geo_Specialty_Terr__c> GeoSpcGS = Database.query(Geo_Spc_QueryGS);
            oldSpecialityGS = '';
            for(Geo_Specialty_Terr__c gst1GS : GeoSpcGS){
                // speciality = gst1.Specialty__c;
                list<String> lstspecialty = gst1GS.Specialty__c.split(','); 
                for (string specialityGS: lstspecialty){         
                    if(oldSpecialityGS.length()!=0 && (!specialityGS.equalsIgnoreCase(oldSpecialityGS))){
                        mappingsGS.put(oldSpecialityGS,toAppendGS);
                        detailsGS = gst1GS.Terr_Name__c+':'+gst1GS.Zip_from__c +'-'+gst1GS.Zip_to__c;
                        toAppendGS = new List<String>();
                        toAppendGS.add(detailsGS);
                    }else{
                        detailsGS = gst1GS.Terr_Name__c+':'+gst1GS.Zip_from__c +'-'+gst1GS.Zip_to__c;
                        toAppendGS.add(detailsGS);
                    }	
                    oldSpecialityGS = specialityGS; 
                }                                                  
            }
            mappingsGS.put(oldSpecialityGS,toAppendGS);
            toAppendGS = new List<String>();
            
            //Geo Speciality Record query
            String GeoQuery1GS = 'SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Country__c FROM Geo_Specialty_Terr__c where recordtype.name = \'Geo_speciality\' and zip_from__c = null and zip_to__c = null and Zip__c != null';
            String GeoQuery2GS = '';
            String Geo_Spc_Query1GS = GeoQuery1GS + GeoQuery2GS + ' order by Specialty__c';
            
            list<Geo_Specialty_Terr__c> GeoSpcrecGS = Database.query(Geo_Spc_Query1GS);
            oldSpecialityGS = '';
            for(Geo_Specialty_Terr__c gst2GS : GeoSpcrecGS){
                //specialityGS = gst2GS.Specialty__c;
                list<String> lstspecialty = gst2GS.Specialty__c.split(','); 
                for (string specialityGS: lstspecialty){
                    list<String> lstZipcodeGS = gst2GS.Zip__c.split(',');			
                    if(oldSpecialityGS.length()!=0 && (!specialityGS.equalsIgnoreCase(oldSpecialityGS))){
                        mappings2GS.put(oldSpecialityGS,toAppendGS);
                        if(lstZipcodeGS.size() > 1){
                            for (string zip: lstZipcodeGS){
                                detailsGS = detailsGS+', '+ gst2GS.Terr_Name__c+':'+zip;
                            }
                        }
                        else
                            detailsGS = gst2GS.Terr_Name__c+':'+gst2GS.Zip__c; 
                        toAppendGS = new List<String>();
                        toAppendGS.add(detailsGS);
                        
                    }else{
                        if(lstZipcodeGS.size() > 1){
                            for (string zip: lstZipcodeGS){
                                detailsGS = detailsGS+', '+ gst2GS.Terr_Name__c+':'+zip;
                            }
                        }
                        else
                            detailsGS = gst2GS.Terr_Name__c+':'+gst2GS.Zip__c; 	
                        toAppendGS.add(detailsGS);
                    }	
                    oldSpecialityGS = specialityGS;
                }
            }
            mappings2GS.put(oldSpecialityGS,toAppendGS);
            
            //Speciality Territory
            Map<String,List<String>> mappingsS = new Map<String,List<String>>();
            String specialityS = '';
            String oldSpecialityS = '';
            String detailsS = '';        
            List<String> toAppendS = new List<String>();
            
            //Speciality Record query
            String GQuery1S = 'SELECT Name,Specialty__c,Terr_Name__c,Country__c FROM Geo_Specialty_Terr__c where recordtype.name = \'Speciality\'';
            String GQuery2S = '';
            String Geo_Spc_QueryS = GQuery1S + GQuery2S + ' order by Specialty__c';
            
            list<Geo_Specialty_Terr__c> GeoSpcS = Database.query(Geo_Spc_QueryS);
            
            for(Geo_Specialty_Terr__c gst1S : GeoSpcS){
                specialityS = gst1S.Specialty__c;
                if(oldSpecialityS.length()!=0 && (!specialityS.equalsIgnoreCase(oldSpecialityS))){
                    mappingsS.put(oldSpecialityS,toAppendS);
                    toAppendS = new List<String>();
                    detailsS = gst1S.Terr_Name__c;            
                    toAppendS.add(detailsS);
                }else{
                    detailsS = gst1S.Terr_Name__c;            
                    toAppendS.add(detailsS);
                }	
                oldSpecialityS = specialityS;
            }
            mappingsS.put(oldSpecialityS,toAppendS);
            
            //Geo Territory
            Map<String,String> mappingsG = new Map<String,String>();
            String specialityG = '';
            String oldSpecialityG = '';
            String detailsG = '';        
            List<String> toAppendG = new List<String>();
            
            //Geo Speciality Record query
            String GQuery1G = 'SELECT Name,Terr_Name__c,Zip__c,Country__c FROM Geo_Specialty_Terr__c where recordtype.name = \'Geo\' and Zip__c != null';
            String GQuery2G = '';
            String Geo_Spc_QueryG = GQuery1G + GQuery2G;
            
            list<Geo_Specialty_Terr__c> GeoSpcG = Database.query(Geo_Spc_QueryG);
            
            for(Geo_Specialty_Terr__c gst1G : GeoSpcG){
                list<String> lstZipcodeG = gst1G.Zip__c.split(',');
                for (string zip: lstZipcodeG){
                    mappingsG.put(zip.toLowerCase(),gst1G.Terr_Name__c);
                }
            }
            Map<ID, Account_Territory_Alignment__c> atl = new Map<ID, Account_Territory_Alignment__c>();
            Account_Territory_Alignment__c atlToAdd;
            Schema.SObjectField ExternalId = Account_Territory_Alignment__c.Fields.External_ID__c;//change
            List<Database.Error> saveErrors = new List<Database.Error>();//change
            
            for(sObject recordItem : records){
                Account acc = (Account)recordItem;
                String accId = acc.Id;
                if(acc.Category__c == 'A'){
                    String accSpeciality = '';
                    String terName = '';
                    integer fromZip, toZip, accZip, zipCodeint;
                    //Account Query builder        
                    String AQuery1 = 'SELECT zipcode__c, account_vod__c, account_vod__r.specialty_1_vod__c, account_vod__r.category__c,account_vod__r.Rule_Territory_List__c FROM Address where zipCode__c != null and account_vod__r.specialty__c != null';
                    String AQuery2 = ' and account_vod__c = :accId';
                    String Act_Query = AQuery1 + AQuery2;
                    
                    list<Schema.Address> Act = Database.query(Act_Query);
                    if(Act.size() > 0){
                        for(Schema.Address accountCatA : Act){
                            accSpeciality = accountCatA.account__r.specialty__c;
                            String Zipcde = accountCatA.zipCode__c;
                            
                            
                            if (Zipcde.length() < 5)
                                Zipcde = Zipcde.leftPad(5,'0');
                            else
                                Zipcde = Zipcde.substring(0,5);
                            
                            if(mappingsGS.containsKey(accSpeciality)){  
                                String FinalChildTerrList='';
                                for(String terrmap : mappingsGS.get(accSpeciality)){
                                    terName = terrmap.split(':')[0];
                                    String[] zipCodes = terrmap.split(':')[1].split('-');
                                    fromZip = Integer.valueof(zipCodes[0]);
                                    toZip = Integer.valueof(zipCodes[1]);
                                    
                                    // Account Rule_Territory_List check for territories in Rule
                                    boolean CheckTerrlist= false;
                                    if(String.IsNotBlank(accountCatA.account__r.Rule_Territory_List__c)){
                                        String[] CheckTerritories = terName.split(';');
                                        
                                        for(String s : CheckTerritories ){
                                            if(accountCatA.account__r.Rule_Territory_List__c.contains(s)){
                                                CheckTerrlist= true;
                                                
                                                if (FinalChildTerrList != null)
                                                    FinalChildTerrList = FinalChildTerrList + s + ';'; 
                                                
                                                if (FinalChildTerrList == null)
                                                    FinalChildTerrList = ';' + s + ';';
                                            }
                                        }
                                    }
                                    
                                    if(Zipcde.isNumeric()){
                                        accZip = Integer.valueof(Zipcde);
                                        if(accZip > fromZip && accZip < toZip){
                                            if(atl.containsKey(accountCatA.account__c)){
                                                atlToAdd = atl.get(accountCatA.account__c);
                                                // if(!atlToAdd.Territory_To_Add__c.contains(terName) && CheckTerrlist)  //and tername is present in Account terr list
                                                //    atlToAdd.Territory_To_Add__c = atlToAdd.Territory_To_Add__c + terName + ';';
                                                
                                                String TerritoryToAdd = atlToAdd.Territory_To_Add__c + FinalChildTerrList; 
                                                list<String> ToBeadd = TerritoryToAdd.split(';');
                                                Set<String> addTerritories =  new Set<String>(ToBeadd);				
                                                String FinalTerrlst = String.join(addTerritories, ';') + ';';  
                                                atlToAdd.Territory_To_Add__c = FinalTerrlst;
                                                
                                                atl.remove(accountCatA.account__c);
                                                atl.put(accountCatA.account__c,atlToAdd);
                                            }else if (CheckTerrlist){ //if tername is present in Account terr list
                                                atlToAdd = new Account_Territory_Alignment__c();
                                                atlToAdd.account__c = accountCatA.account__c;
                                                atlToAdd.External_ID__c = accountCatA.account__c;
                                                atlToAdd.Territory_To_Add__c = FinalChildTerrList;                        
                                                atl.put(accountCatA.account__c,atlToAdd);
                                            }
                                        }
                                    }
                                }
                            }
                            if(mappings2GS.containsKey(accSpeciality)){
                                String FinalChildTerrList='';
                                String terrtoinsert = '';
                                list<String> terrmapnew = mappings2GS.get(accSpeciality);
                                String allstring = String.join(terrmapnew, ',');
                                list<String> Map2TerrZippair = allstring.split(',');
                                for (string TerrZip: Map2TerrZippair){
                                    terName = TerrZip.split(':')[0];
                                    String zipCode = TerrZip.split(':')[1];
                                    
                                    // Account Rule_Territory_List check for territories in Rule
                                    boolean CheckTerrlist= false;
                                    if(String.IsNotBlank(accountCatA.account__r.Rule_Territory_List__c)){
                                        String[] CheckTerritories = terName.split(';');
                                        
                                        for(String s : CheckTerritories ){
                                            if(accountCatA.account__r.Rule_Territory_List__c.contains(s)){
                                                CheckTerrlist= true;
                                                
                                                if (FinalChildTerrList != null)
                                                    FinalChildTerrList = FinalChildTerrList + s + ';'; 
                                                
                                                if (FinalChildTerrList == null)
                                                    FinalChildTerrList = ';' + s + ';';
                                            }
                                        }
                                    }     
                                    
                                    if(Zipcde.length()!=0 && zipCode.length() != 0 && Zipcde == zipCode){
                                        terrtoinsert = terrtoinsert +';'+terName+';';
                                        if(atl.containsKey(accountCatA.account__c)){
                                            atlToAdd = atl.get(accountCatA.account__c); 
                                            // if(!atlToAdd.Territory_To_Add__c.contains(terName) && CheckTerrlist)   //and tername is present in Account terr list
                                            //   atlToAdd.Territory_To_Add__c = atlToAdd.Territory_To_Add__c + terName + ';';
                                            
                                            String TerritoryToAdd = atlToAdd.Territory_To_Add__c + FinalChildTerrList; 
                                            list<String> ToBeadd = TerritoryToAdd.split(';');
                                            Set<String> addTerritories =  new Set<String>(ToBeadd);				
                                            String FinalTerrlst = String.join(addTerritories, ';') + ';';  
                                            atlToAdd.Territory_To_Add__c = FinalTerrlst;
                                            
                                            atl.remove(accountCatA.account__c);
                                            atl.put(accountCatA.account__c,atlToAdd);
                                        }else if(CheckTerrlist){ //and tername is present in Account terr list
                                            atlToAdd = new Account_Territory_Alignment__c();
                                            atlToAdd.account__c = accountCatA.account__c;
                                            atlToAdd.External_ID__c = accountCatA.account__c;
                                            atlToAdd.Territory_To_Add__c = FinalChildTerrList;                        
                                            atl.put(accountCatA.account__c,atlToAdd);
                                        }
                                    }
                                }
                            }
                        }
                    }
                    
                }
                
                else if(acc.Category__c == 'B'){
                    String accSpeciality = '';
                    String terName = '';       
                    List<String> specialityMappings =  new List<String>();
                    //Account Query builder        
                    String Query1 = 'SELECT account__c, account__r.specialty__c, account_vod__r.category__c,account__r.Rule_Territory_List__c FROM Address where account__c = :accId and account__r.specialty__c != null';
                    String Query2 = '';
                    String Act_Query = Query1 + Query2;
                    
                    
                    list<Schema.Address> Act = Database.query(Act_Query);
                    if(Act.size() > 0){
                        for(Schema.Address addrCatA: Act){
                            String FinalChildTerrList='';
                            accSpeciality = addrCatA.account__r.specialty__c;  
                            
                            
                            if(mappingsS.containsKey(accSpeciality)){
                                specialityMappings = mappingsS.get(accSpeciality);
                                
                                for(String terrmap : mappingsS.get(accSpeciality)){
                                    
                                    // Account Rule_Territory_List check for territories in Rule
                                    boolean CheckTerrlist= false;
                                    if(String.IsNotBlank(addrCatA.account__r.Rule_Territory_List__c)){
                                        String[] CheckTerritories = terrmap.split(';');
                                        
                                        for(String s : CheckTerritories ){
                                            if(addrCatA.account__r.Rule_Territory_List__c.contains(s)){
                                                CheckTerrlist= true;
                                                
                                                if (FinalChildTerrList != null)
                                                    FinalChildTerrList = FinalChildTerrList + s + ';'; 
                                                
                                                if (FinalChildTerrList == null)
                                                    FinalChildTerrList = ';' + s + ';';
                                            }
                                        }
                                    }
                                    
                                    
                                    if(atl.containsKey(addrCatA.account__c)){
                                        atlToAdd = atl.get(addrCatA.account__c); 
                                        // if(!atlToAdd.Territory_To_Add__c.contains(terrmap) && CheckTerrlist)   //and tername is present in Account terr list  
                                        //     atlToAdd.Territory_To_Add__c = atlToAdd.Territory_To_Add__c + terrmap + ';'; 
                                        // if(CheckTerrlist && FinalChildTerrList != null) {  //and tername is present in Account terr list  
                                        String TerritoryToAdd = atlToAdd.Territory_To_Add__c + FinalChildTerrList; 
                                        list<String> ToBeadd = TerritoryToAdd.split(';');
                                        Set<String> addTerritories =  new Set<String>(ToBeadd);				
                                        String FinalTerrlst = String.join(addTerritories, ';') + ';';  
                                        atlToAdd.Territory_To_Add__c = FinalTerrlst;
                                        // }
                                        
                                        atl.remove(addrCatA.account__c);
                                        atl.put(addrCatA.account__c,atlToAdd);
                                    }else if(CheckTerrlist){            //and tername is present in Account terr list         
                                        atlToAdd = new Account_Territory_Alignment__c();
                                        atlToAdd.account__c = addrCatA.account__c;
                                        atlToAdd.External_ID__c = addrCatA.account__c;
                                        atlToAdd.Territory_To_Add__c =  FinalChildTerrList;                        
                                        atl.put(addrCatA.account__c,atlToAdd);                                     
                                    }
                                }
                            }
                        }
                    }
                    
                }
                
                
                else if(acc.Category__c == 'C'){
                    String accSpeciality = '';
                    String terName = '';       
                    List<String> specialityMappings =  new List<String>();
                    integer zipCode, accZip;
                    
                    
                    //Account Query builder        
                    String Query1 = 'SELECT zipCode__c, account__c, account__r.category__c,account__r.Rule_Territory_List__c FROM Address where account__c = :accId and zipCode__c != null';
                    String Query2 = '';
                    String Act_Query = Query1 + Query2;
                    
                    list<Schema.Address> Act = Database.query(Act_Query);
                    if(Act.size() > 0){
                        List<Error_Log__c> errorListFotAct = new List<Error_Log__c>();
                        for(Schema.Address accountCatA : Act){
                            String FinalChildTerrList='';
                            String Zipcde = accountCatA.zipCode__c;
                            if (Zipcde.length() < 5)
                                Zipcde = Zipcde.leftPad(5,'0');
                            else
                                Zipcde = Zipcde.substring(0,5);
                            system.debug('ATA Account : '+ accountCatA);
                            
                            // Account Rule_Territory_List check for territories in Rule
                            String TerrName_GeoRule = mappingsG.get(Zipcde.toLowerCase());
                            boolean CheckTerrlist= false;
                            if(TerrName_GeoRule != null){
                                if(String.IsNotBlank(accountCatA.account__r.Rule_Territory_List__c)){
                                    String[] CheckTerritories = TerrName_GeoRule.split(';');
                                    
                                    for(String s : CheckTerritories ){
                                        if(accountCatA.account__r.Rule_Territory_List__c.contains(s)){
                                            CheckTerrlist= true;
                                            
                                            if (FinalChildTerrList != null)
                                                FinalChildTerrList = FinalChildTerrList + s + ';'; 
                                            
                                            if (FinalChildTerrList == null)
                                                FinalChildTerrList = ';' + s + ';';
                                        }
                                    }
                                }
                                
                                if(String.IsNotBlank(accountCatA.account__r.Rule_Territory_List__c)){
                                    if(mappingsG.containsKey(Zipcde.toLowerCase())){
                                        if(atl.containsKey(accountCatA.account__c)){
                                            atlToAdd = atl.get(accountCatA.account__c); 
                                            //To Calculate the finalised Terr to Add
                                            String TerritoryToAdd = atlToAdd.Territory_To_Add__c + FinalChildTerrList;
                                            list<String> ToBeadd = TerritoryToAdd.split(';');
                                            Set<String> addTerritories =  new Set<String>(ToBeadd);				
                                            String FinalTerrlst = String.join(addTerritories, ';') + ';';  
                                            atlToAdd.Territory_To_Add__c = FinalTerrlst;
                                            
                                            atl.remove(accountCatA.account__c);
                                            atl.put(accountCatA.account__c,atlToAdd);
                                        }else if(FinalChildTerrList != null){
                                            atlToAdd = new Account_Territory_Alignment__c();
                                            atlToAdd.account__c = accountCatA.account__c;
                                            atlToAdd.External_ID__c = accountCatA.account__c;
                                            atlToAdd.Territory_To_Add__c =  FinalChildTerrList;                        
                                            atl.put(accountCatA.account__c,atlToAdd);                                                           
                                        }
                                    }
                                }
                            }
                            else{
                                //Write into Error table that Terr doesn't exist for Accounts address
                                
                                Error_Log__c errorLog = new Error_Log__c();
                                errorLog.Error_Details__c='Territory doesnt exist for Accounts address';
                                errorLog.Specialty__c = 'Account is:' +accountCatA.account__c;
                                errorListFotAct.add(errorLog);
                            }
                            
                        }
                        if(!errorListFotAct.isEmpty()){
                            insert errorListFotAct;
                        }
                    } 
                }
                
            }  
            
            
            
            system.debug('ATA Details: ' + atl);
            if(!atl.isEmpty()){
                //New Code Manikanta  
                List<Database.upsertResult>  lstUpsertList = new List<Database.upsertResult>();
                lstUpsertList.addall(Database.upsert(atl.values(),ExternalId,false));
                RecordSize = RecordSize + atl.size();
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
                        errorLog.Specialty__c = 'ATAGeneratorNewBatch Geo Upsert Operation';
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
                        acc1.Territory_Processed__c = true;
                        AccUpdate.add(acc1);
                    }
                }
                
                /* if(AccUpdate.isEmpty()){
JobStatus = 'Success';
JobError.add('Rules are executed for ' +atl.size() +' Accounts');
} */
                
                if(!AccUpdate.isEmpty()){
                    update AccUpdate;
                    
                    // JobStatus = 'Success';
                    // JobError.add('Rules are executed for ' +AccUpdate.size() +' Accounts'  +'\n');
                }
                /* 
//Update ATL Job Details
ATL_Job_Detail__c UpdJob = [select id,name,Status__c,Error__c from ATL_Job_Detail__c where id=:JobId];
if (JobStatus =='Success')
{
UpdJob.Status__c = 'Completed Successfully';
UpdJob.Error__c = JobError.toString();

}

update UpdJob;
JobError.clear();
*/
            }
            
        }
        catch(exception e){
            Error_Log__c errorLog = new Error_Log__c();
            errorLog.Error_Details__c = e.getMessage();
            errorLog.Specialty__c = 'ATAGeneratorNewBatch Geo';
            insert errorLog;
        }
        
    }
    
    public void finish(Database.BatchableContext bc){
        
        system.debug('JobId: '+ JobId);
        system.debug('Record Size: ' +  RecordSize);
        
        //Update ATL Job Details
        ATL_Job_Detail__c UpdJob = [select id,name,Status__c,Error__c from ATL_Job_Detail__c where id=:JobId];
        
        // JobError.add( RecordSize + 'ATL records Upserted successfully through batch process' +'\n');
        UpdJob.Status__c = 'Completed Successfully';
        UpdJob.Error__c = RecordSize + ' ATL records Upserted successfully through batch process' +'\n';
        
        
        update UpdJob;
        
        //Send Email Notification:
        
        String[] toAddresses = new String[] {'suchitra.nagaraju@hellocanopy.com'};
            String[] ccAddresses = new String[] {'suchitra.nagaraju@hellocanopy.com'};
                Contact Cont = [select id,name from contact where name = 'Suchitra Nagaraju'];   
        
        Messaging.SingleEmailMessage message = new  Messaging.SingleEmailMessage();        
        message.setTargetObjectId(cont.id); 
        message.setToAddresses(toAddresses);
        message.setCcAddresses(ccAddresses);
        message.setSenderDisplayName('Company Support'); 
        message.setReplyTo('no-reply@company.com');
        message.setUseSignature(false); 
        message.setBccSender(false); 
        message.setSaveAsActivity(false); 
        EmailTemplate emailTemplate = [Select Id,Subject,Description,HtmlValue,DeveloperName,Body from EmailTemplate where name = 'ATL Job: ATL Job Execution Results'];
        message.setTemplateID(emailTemplate.Id); 
        message.setWhatId(UpdJob.Id); //This is important for the merge fields in template to work
        
        Messaging.SingleEmailMessage[] messages = new List<Messaging.SingleEmailMessage> {message};
            Messaging.SendEmailResult[] results = Messaging.sendEmail(messages);
        
        if (results[0].success) 
        {
            System.debug('The email was sent successfully.');
        } else {
            System.debug('The email failed to send: ' +  results[0].errors[0].message);
        }
        
        // execute any post-processing operations
        // 
        
        list<Account> ActHrchylist = [SELECT Id,Hierarchy__c FROM Account where Hierarchy__c != null and Hierarchy_Processed__c = false];
        // call batch class to process ATA for Heirachy assignment
        
       if(ActHrchylist.size() > 0){
           ATAGeneratorNewBatchHierarchy ATAG = new ATAGeneratorNewBatchHierarchy();
           Database.executeBatch(ATAG, 25);
        }
        
        
    }
}