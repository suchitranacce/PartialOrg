public class ATLGeneratorNew {
    
    public String selectedCategory {set;get;}
    public String selectedCountry {set;get;}
    public String selectedProdMetrics {set;get;}
    public boolean sendEmail {set;get;}
    public boolean ReviewVal {set;get;}    
    public boolean previewATL {set;get;}
    public Id JobId {set;get;}
    public string JobStatus;
    public list<string> JobError = new list<string>();
    public static String ProductMetricsRes = 'False';
    public List<ATL_Job_Detail__c> JobDetails {set;get;}
    public String AddrCountry;
    public String name {get; set;}
    public list<Id> ActIdsProdMtr = new list<Id>();
    public Map<Id, String> ProdMetrlist = new map<Id, string>();
    public String ProdMetricTerrList;
    public String AtlUpdcheck = 'true';
    public list<Account_Territory_Preview__c> ATLPrev = new list<Account_Territory_Preview__c>();
    public Account_Territory_Preview__c ATLPrevRec;
    
    public void Jobaccess(){
        JobDetails = [SELECT id,Name,createddate,lastmodifieddate,Job_Category__c,country__c,Product_Metrics_Check__c,Status__c,Error__c FROM ATL_Job_Detail__c order by createddate desc limit 100];
        
    }
    
    /*  public void show(){
name = 'inside the show method';
}*/
    
    public void prepareTrigger(){
        try{
            /*Create a Record to track Submitted Job Details */
            String JobCategory;
            if (selectedCategory == 'A') JobCategory = 'Alignment based on Geo and Speciality';
            if (selectedCategory == 'B') JobCategory = 'Alignment based on Speciality only';
            if (selectedCategory == 'C') JobCategory = 'Alignment based on Geo only';
            if (selectedCategory == 'D') JobCategory = 'Alignment based on Parent Account';
            if (selectedCategory == 'E') JobCategory = 'Alignment based on Child Account';
            if (selectedCategory == 'All') JobCategory = 'All';
            
            system.debug(selectedCategory);
            ATL_Job_Detail__c SubmittedJob = new ATL_Job_Detail__c(Job_Category__c =JobCategory,Status__c='In Progress',Country__c =selectedCountry,Product_Metrics_Check__c =selectedProdMetrics);
            insert SubmittedJob;
            JobId = SubmittedJob.id;
            
            if(selectedCountry != null && selectedCountry != 'All')
                AddrCountry  = selectedCountry.toLowercase();
            
            if(selectedCategory != null && selectedCategory.equalsIgnoreCase('All')){
                Integer Add = [SELECT count() FROM Address where account__r.category__c != null and account__r.Territory_Processed__c = false];
                if(Add < 1000){
                    geoSpeciality();
                    speciality();
                    geo();
                    //parent();
                   // child();
                }
                else{
                    JobStatus ='Batch';
                    JobError.add('Total number of accounts greater than 1000 use batch class for territory assignment or Indivudal Category');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,'Total number of accounts greater than 1000 use batch class for territory assignment or Indivudal Category'));
                }
                
            }else if(selectedCategory != null && selectedCategory.equalsIgnoreCase('A')){
                Integer AddA = [SELECT count() FROM Address where account__r.category__c = 'A' and zipCode__c != null and account__r.Territory_Processed__c = false];
                if(AddA < 1000){
                    geoSpeciality();
                }
                else{
                    JobStatus ='Batch';
                    JobError.add('Total number of accounts in Geo Speciality (Cat A) greater than 1000 use batch class for territory assignment');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,'Total number of accounts in Geo Speciality (Cat A) greater than 1000 use batch class for territory assignment'));
                }
            }else if(selectedCategory != null && selectedCategory.equalsIgnoreCase('B')){
                Integer AddB = [SELECT count() FROM Address where account__r.category__c = 'B' and account__r.Territory_Processed__c = false];
                if(AddB < 1000){
                    speciality();
                }
                else{
                    JobStatus ='Batch';
                    JobError.add('Total number of accounts in Speciality (Cat B) greater than 1000 use batch class for territory assignment');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,'Total number of accounts in Speciality (Cat B) greater than 1000 use batch class for territory assignment'));
                }
            }else if(selectedCategory != null && selectedCategory.equalsIgnoreCase('C')){
                system.debug('IN');
                Integer AddC = [SELECT count() FROM Address where account__r.category__c = 'C' and account__r.Territory_Processed__c = false];
                if(AddC < 1000){
                    geo();
                }
                else{
                    JobStatus ='Batch';
                    JobError.add('Total number of accounts in Geo (Cat C) greater than 1000 use batch class for territory assignment');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,' Total number of accounts in Geo (Cat C) greater than 1000 use batch class for territory assignment'));
                }
            }/*else if(selectedCategory != null && selectedCategory.equalsIgnoreCase('D')){
                Integer AddD = [SELECT count() FROM Child_Account_vod__c where Child_Account_vod__r.Hierarchy__c = 'Assign_HCP' and Child_Account_vod__r.Hierarchy_Processed__c = false];
                if(AddD < 1000){
                    parent();
                }
                else{
                    JobStatus ='Batch';
                    JobError.add('Total number of accounts in Parent (Cat D) greater than 1000 use batch class for territory assignment');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,' Total number of accounts in Parent (Cat D) greater than 1000 use batch class for territory assignment'));
                }
            }else if(selectedCategory != null && selectedCategory.equalsIgnoreCase('E')){
                Integer AddD = [SELECT count() FROM Child_Account_vod__c where Parent_Account_vod__r.Hierarchy__c = 'Assign_HCO' and Parent_Account_vod__r.Hierarchy_Processed__c = false];
                if(AddD < 1000){
                    child();
                }
                else{
                    JobStatus ='Batch';
                    JobError.add('Total number of accounts in Child (Cat E) greater than 1000 use batch class for territory assignment');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,' Total number of accounts in Child (Cat E) greater than 1000 use batch class for territory assignment'));
                } 
            }*/
            
            //Update ATL Job Details
            ATL_Job_Detail__c UpdJob = [select id,name,Status__c,Error__c from ATL_Job_Detail__c where id=:JobId];
            if (JobStatus =='Success' && ATLPrev.size() == 0)
            {
                UpdJob.Status__c = 'Completed Successfully';
                UpdJob.Error__c = JobError.toString();
                
            }
            if (JobStatus =='Failure' && ATLPrev.size() == 0)
            {
                UpdJob.Status__c = 'Failed';
                UpdJob.Error__c = JobError.toString();    
            }
            if (ATLPrev.size() > 0)
            {
                UpdJob.Status__c = 'Review Pending';
                UpdJob.Error__c = JobError.toString();
            }
            if (JobStatus =='Batch')
            {
                UpdJob.Status__c = 'Run Batch Method';
                UpdJob.Error__c = JobError.toString();
            }
            update UpdJob;
            JobError.clear();
            Contact Cont = [select id,name from contact where name = 'Suchitra Nagaraju'];
            EmailTemplate emailTemplate = [Select Id,Subject,Description,HtmlValue,DeveloperName,Body from EmailTemplate where name = 'ATL Job: ATL Job Execution Results'];
            if(sendEmail)
                sendNotificationOnJobExecution(UpdJob.id, cont.id, emailTemplate.Id);
            
        }catch(exception e){
            ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,e.getMessage()));
        }
    }
    
    public Map<String,List<String>> getMappings(){
        return null;
    }
    
    public void geoSpeciality(){
        Map<String,List<String>> mappings = new Map<String,List<String>>();
        Map<String,List<String>> mappings2 = new Map<String,List<String>>();
        String speciality = '';
        String oldSpeciality = '';
        String details = '';        
        List<String> toAppend = new List<String>();
        Schema.SObjectField ExternalId = Account_Territory_Loader_vod__c.Fields.External_ID_vod__c;//change
        List<Database.Error> saveErrors = new List<Database.Error>();//change
        
        try{
            //Geo Speciality Record query
            String GQuery1 = 'SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where recordtype.name = \'Geo_speciality\' and zip_from__c != null and zip_to__c != null and Zip__c = null';
            String GQuery2 = '';
            if(selectedCountry != null && selectedCountry != 'All')
                GQuery2 = ' and Country__c = :selectedCountry';
            else
                GQuery2='';
            String Geo_Spc_Query = GQuery1 + GQuery2 + ' order by Specialty__c';
            
            list<Geo_Specialty_Terr__c> GeoSpc = Database.query(Geo_Spc_Query);
            oldSpeciality = '';
            for(Geo_Specialty_Terr__c gst1 : GeoSpc){
                // speciality = gst1.Specialty__c;
                list<String> lstspecialty = gst1.Specialty__c.split(','); 
                for (string specialty: lstspecialty){         
                    if(oldSpeciality.length()!=0 && (!specialty.equalsIgnoreCase(oldSpeciality))){
                        mappings.put(oldSpeciality,toAppend);
                        details = gst1.Terr_Name__c+':'+gst1.Zip_from__c +'-'+gst1.Zip_to__c;
                        toAppend = new List<String>();
                        toAppend.add(details);
                    }else{
                        details = gst1.Terr_Name__c+':'+gst1.Zip_from__c +'-'+gst1.Zip_to__c;
                        toAppend.add(details);
                    }	
                    oldSpeciality = specialty; 
                }
            }
            mappings.put(oldSpeciality,toAppend);
            toAppend = new List<String>();
            
            //Geo Speciality Record query
            String GeoQuery1 = 'SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Country__c FROM Geo_Specialty_Terr__c where recordtype.name = \'Geo_speciality\' and zip_from__c = null and zip_to__c = null and Zip__c != null';
            String GeoQuery2 = '';
            if(selectedCountry != null && selectedCountry != 'All')
                GeoQuery2 = ' and Country__c = :selectedCountry';
            else
                GeoQuery2='';
            String Geo_Spc_Query1 = GeoQuery1 + GeoQuery2 + ' order by Specialty__c';
            
            list<Geo_Specialty_Terr__c> GeoSpcrec = Database.query(Geo_Spc_Query1);
            oldSpeciality = '';
            for(Geo_Specialty_Terr__c gst2 : GeoSpcrec){
                // speciality = gst2.Specialty__c; 
                list<String> lstspecialty = gst2.Specialty__c.split(','); 
                for (string specialty: lstspecialty){
                    list<String> lstZipcode = gst2.Zip__c.split(',');			
                    if(oldSpeciality.length()!=0 && (!specialty.equalsIgnoreCase(oldSpeciality))){
                        mappings2.put(oldSpeciality,toAppend);
                        if(lstZipcode.size() > 1){
                            for (string zip: lstZipcode){
                                details = details+', '+ gst2.Terr_Name__c+':'+zip;
                            }
                        }
                        else
                            details = gst2.Terr_Name__c+':'+gst2.Zip__c; 
                        toAppend = new List<String>();
                        toAppend.add(details);
                        
                    }else{
                        if(lstZipcode.size() > 1){
                            for (string zip: lstZipcode){
                                details = details+', '+ gst2.Terr_Name__c+':'+zip;
                            }
                        }
                        else
                            details = gst2.Terr_Name__c+':'+gst2.Zip__c; 	
                        toAppend.add(details);
                    }	
                    oldSpeciality = specialty;  
                }
            }
            mappings2.put(oldSpeciality,toAppend);        
            String accSpeciality = '';
            String terName = '';
            Map<ID, Account_Territory_Loader_vod__c> atl = new Map<ID, Account_Territory_Loader_vod__c>();
            Account_Territory_Loader_vod__c atlToAdd;
            integer fromZip, toZip, accZip, zipCodeint; 
            
            //Account Query builder        
            String AQuery1 = 'SELECT zipCode__c, account__c, account__r.specialty__c, account__r.category__c, Country__c,account__r.Territory_Processed__c FROM Address where account__r.category__c = \'A\' and zipCode__c != null and account__r.Territory_Processed__c = false';
            String AQuery2 = '';
            if(selectedCountry != null && selectedCountry != 'All')
                AQuery2 = ' and Country_vod__c = :AddrCountry';
            else
                AQuery2='';
            String Act_Query = AQuery1 + AQuery2;
            
            
            list<Schema.Address> Act = Database.query(Act_Query);
            
            //Consideration of Product Segment Check
            if (selectedProdMetrics != null && selectedProdMetrics == 'Yes'){
                for(Schema.Address addrCatA: Act){
                    ActIdsProdMtr.add(addrCatA.account__c);
                }
               // ProdMetrlist = ProdMetricsResult(ActIdsProdMtr);
            }
            
            for(Schema.Address accountCatA : Act){
                accSpeciality = accountCatA.account__r.specialty__c;
                String Zipcde = accountCatA.zipCode__c;
                if (Zipcde.length() < 5)
                    Zipcde = Zipcde.leftPad(5,'0');
                else
                    Zipcde = Zipcde.substring(0,5);
                
                
                if(mappings.containsKey(accSpeciality)){            	
                    for(String terrmap : mappings.get(accSpeciality)){
                        terName = terrmap.split(':')[0];
                        String[] zipCodes = terrmap.split(':')[1].split('-');
                        fromZip = Integer.valueof(zipCodes[0]);
                        toZip = Integer.valueof(zipCodes[1]);
                        
                        //Consideration of Product Segment Check
                        if (ProdMetrlist != null && selectedProdMetrics != null && selectedProdMetrics == 'Yes'){
                            String ProdMetricTerrList = ProdMetrlist.get(accountCatA.account__c);
                            if (ProdMetricTerrList != null && ProdMetricTerrList.length() > 0 && ProdMetricTerrList.contains(terName)){
                                AtlUpdcheck = 'true';
                            }
                            else
                                AtlUpdcheck = 'false'; 
                        }
                        else if (ProdMetrlist.size() == 0 && selectedProdMetrics != null && selectedProdMetrics == 'Yes')
                            AtlUpdcheck = 'false'; 
                        else
                            AtlUpdcheck = 'true';
                        
                        
                        if (AtlUpdcheck == 'true'){					
                            if(Zipcde.isNumeric()){
                                accZip = Integer.valueof(Zipcde);
                                if(accZip > fromZip && accZip < toZip){
                                    if(atl.containsKey(accountCatA.account__c)){
                                        atlToAdd = atl.get(accountCatA.account__c);
                                        if(!atlToAdd.Territory_To_Add_vod__c.contains(terName))  
                                            atlToAdd.Territory_To_Add_vod__c = atlToAdd.Territory_To_Add_vod__c + terName + ';';
                                        atl.remove(accountCatA.account__c);
                                        atl.put(accountCatA.account__c,atlToAdd);
                                    }else{
                                        atlToAdd = new Account_Territory_Loader_vod__c();
                                        atlToAdd.Account_vod__c = accountCatA.account__c;
                                        atlToAdd.External_ID_vod__c = accountCatA.account__c;
                                        atlToAdd.Territory_To_Add_vod__c = ';'+terName+';';                        
                                        atl.put(accountCatA.account__c,atlToAdd);
                                    }
                                }
                            }
                        }
                    }
                }
                if(mappings2.containsKey(accSpeciality)){
                    String terrtoinsert = '';
                    list<String> terrmapnew = mappings2.get(accSpeciality);
                    String allstring = String.join(terrmapnew, ',');
                    list<String> Map2TerrZippair = allstring.split(',');
                    for (string TerrZip: Map2TerrZippair){
                        terName = TerrZip.split(':')[0];
                        String zipCode = TerrZip.split(':')[1];
                        
                        //Consideration of Product Segment Check
                        if (ProdMetrlist != null && selectedProdMetrics != null && selectedProdMetrics == 'Yes'){
                            String ProdMetricTerrList = ProdMetrlist.get(accountCatA.account__c);
                            if (ProdMetricTerrList != null && ProdMetricTerrList.length() > 0 && ProdMetricTerrList.contains(terName)){
                                AtlUpdcheck = 'true';
                            }
                            else
                                AtlUpdcheck = 'false'; 
                        }
                        else if (ProdMetrlist.size() == 0 && selectedProdMetrics != null && selectedProdMetrics == 'Yes')
                            AtlUpdcheck = 'false'; 
                        else
                            AtlUpdcheck = 'true';
                        
                        
                        if (AtlUpdcheck == 'true'){			
                            
                            if(Zipcde.length()!=0 && zipCode.length() != 0 && Zipcde==zipCode){
                                terrtoinsert = terrtoinsert +';'+terName+';';
                                if(atl.containsKey(accountCatA.account__c)){
                                    atlToAdd = atl.get(accountCatA.account__c); 
                                    if(!atlToAdd.Territory_To_Add_vod__c.contains(terName))  
                                        atlToAdd.Territory_To_Add_vod__c = atlToAdd.Territory_To_Add_vod__c + terName + ';';                           
                                    atl.remove(accountCatA.account__c);
                                    atl.put(accountCatA.account__c,atlToAdd);
                                }else{
                                    atlToAdd = new Account_Territory_Loader_vod__c();
                                    atlToAdd.Account_vod__c = accountCatA.account__c;
                                    atlToAdd.External_ID_vod__c = accountCatA.account__c;
                                    atlToAdd.Territory_To_Add_vod__c = terrtoinsert;                        
                                    atl.put(accountCatA.account__c,atlToAdd);
                                } 
                                
                            }
                        }
                    }
                }
            }
            
            List<Account> AccCatC = [select id,Territory_Processed__c From account where category__c = 'A' and Territory_Processed__c = false];
            if(atl.isEmpty()){
                JobStatus = 'Success';
                JobError.add('No Speciality(Cat A) category ATL records were found to upsert of ' +AccCatC.size() +' Accounts for given criteria');
                ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,' No Speciality(Cat A) category ATL records were found to upsert of ' +AccCatC.size() +' Accounts for given criteria.Thank you!'));
            }
            
            if(!atl.isEmpty()){
                if(previewATL){
                    for(Account_Territory_Loader_vod__c ATLRec:atl.values()){
                        
                        ATLPrevRec = new Account_Territory_Preview__c();
                        ATLPrevRec.Account__c = ATLRec.Account_vod__c;
                        ATLPrevRec.Territory_To_Add__c = ATLRec.Territory_To_Add_vod__c;
                        ATLPrevRec.ATL_Job_Detail__c = JobId;
                        ATLPrevRec.Status__c = 'Review Pending';
                        ATLPrev.add(ATLPrevRec);
                    }
                    insert ATLPrev;
                    JobStatus = 'Review Pending';
                    JobError.add(atl.size() + ' Geo Speciality(Cat A) category ATL Preview records Upserted of ' +AccCatC.size() +' Accounts' +  '\n');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,atl.size() + ' Geo Speciality(Cat A) category ATL Preview records Upserted of ' +AccCatC.size() +' Accounts.Please Review the details and confirm.Thank you!'));
                }
                else
                {  
                    List<Database.upsertResult>  lstUpsertList = new List<Database.upsertResult>();
                    lstUpsertList.addall(Database.upsert(atl.values(),ExternalId,false));
                    for(Database.UpsertResult upsertOpertion : lstUpsertList){
                        if(!upsertOpertion.isSuccess()){
                            saveErrors.addAll(upsertOpertion.getErrors());
                        }
                    }               
                    JobStatus = 'Success';
                    JobError.add(atl.size() + ' Geo Speciality(Cat A) category ATL records Upserted of ' +AccCatC.size() +' Accounts' +  '\n');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,atl.size() + '  Geo Speciality(Cat A) category ATL records Upserted of ' +AccCatC.size() +' Accounts.Thank you!'));
                    
                    
                    List<Account> AccUpdate = new List<Account>();
                    
                    for(Account acc1:AccCatC){
                        if(atl.containsKey(acc1.id)){
                            acc1.Territory_Processed__c = true;
                            AccUpdate.add(acc1);
                        }
                    }
                    if(!AccUpdate.isEmpty()){
                        update AccUpdate;
                    }
                }
                if(!saveErrors.isEmpty()){
                    List<Error_Log__c> errorList = new List<Error_Log__c>();
                    for(Database.Error err : saveErrors){
                        Error_Log__c errorLog = new Error_Log__c();
                        errorLog.Error_Details__c=err.getMessage();
                        errorLog.Specialty__c = 'ATLGeneratorNew Geo_Speciality Upsert Operation';
                        errorList.add(errorLog);
                    }
                    if(!errorList.isEmpty()){
                        insert errorList;
                    }
                }
                
            }  
        }catch(exception e){
            JobStatus = 'Failure';
            JobError.add(e.getMessage());
            ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,e.getMessage()));
            Error_Log__c errorLog = new Error_Log__c();
            errorLog.Error_Details__c = e.getMessage();
            errorLog.Specialty__c = 'ATLGeneratorNew Geo_Speciality';
            insert errorLog;
        }
    }
    
    
    public void speciality(){
        Map<String,List<String>> mappings = new Map<String,List<String>>();
        String speciality = '';
        String oldSpeciality = '';
        String details = '';        
        List<String> toAppend = new List<String>();
        Schema.SObjectField ExternalId = Account_Territory_Loader_vod__c.Fields.External_ID_vod__c;//change
        List<Database.Error> saveErrors = new List<Database.Error>();//change
        ATLPrev = new list<Account_Territory_Preview__c>();
        try{
            //Geo Speciality Record query
            String GQuery1 = 'SELECT Name,Specialty__c,Terr_Name__c,Country__c FROM Geo_Specialty_Terr__c where recordtype.name = \'Speciality\'';
            String GQuery2 = '';
            if(selectedCountry != null && selectedCountry != 'All')
                GQuery2 = ' and Country__c = :selectedCountry';
            else
                GQuery2='';
            String Geo_Spc_Query = GQuery1 + GQuery2 + ' order by Specialty__c';
            
            list<Geo_Specialty_Terr__c> GeoSpc = Database.query(Geo_Spc_Query);
            
            for(Geo_Specialty_Terr__c gst1 : GeoSpc){
                //speciality = gst1.Specialty__c;
                list<String> lstspecialty = gst1.Specialty__c.split(','); 
                for (string specialty: lstspecialty){
                    if(oldSpeciality.length()!=0 && (!specialty.equalsIgnoreCase(oldSpeciality))){
                        mappings.put(oldSpeciality,toAppend);
                        toAppend = new List<String>();
                        details = gst1.Terr_Name__c;            
                        toAppend.add(details);
                    }else{
                        details = gst1.Terr_Name__c;            
                        toAppend.add(details);
                    }	
                    oldSpeciality = specialty;
                }
            }
            
            mappings.put(oldSpeciality,toAppend);
            String accSpeciality = '';
            String terName = '';
            Map<ID, Account_Territory_Loader_vod__c> atl = new Map<ID, Account_Territory_Loader_vod__c>();
            Account_Territory_Loader_vod__c atlToAdd;        
            List<String> specialityMappings =  new List<String>(); 
            //Account Query builder        
            String Query1 = 'SELECT zip_vod__c, account_vod__c, account_vod__r.specialty_1_vod__c, account_vod__r.category__c,Country_vod__c,account_vod__r.Territory_Processed__c FROM Address_vod__c where account_vod__r.category__c = \'B\' and account_vod__r.Territory_Processed__c = false';
            String Query2 = '';
            if(selectedCountry != null && selectedCountry != 'All')
                Query2 = ' and Country_vod__c = :AddrCountry';
            else
                Query2='';
            String Act_Query = Query1 + Query2;
            
            
            list<Schema.Address> Act = Database.query(Act_Query);
            
            //Consideration of Product Segment Check
            if (selectedProdMetrics != null && selectedProdMetrics == 'Yes'){
                for(Schema.Address addrCatA: Act){
                    ActIdsProdMtr.add(addrCatA.account__c);
                }
               // ProdMetrlist = ProdMetricsResult(ActIdsProdMtr);
            }
            
            for(Schema.Address addrCatA: Act){
                accSpeciality = addrCatA.account__r.specialty__c;            
                if(mappings.containsKey(accSpeciality)){
                    specialityMappings = mappings.get(accSpeciality);
                    
                    for(String terrmap : mappings.get(accSpeciality)){
                        //Consideration of Product Segment Check
                        if (ProdMetrlist != null && selectedProdMetrics != null && selectedProdMetrics == 'Yes'){
                            String ProdMetricTerrList = ProdMetrlist.get(addrCatA.account__c);
                            if (ProdMetricTerrList != null && ProdMetricTerrList.length() > 0 && ProdMetricTerrList.contains(terrmap)){
                                AtlUpdcheck = 'true';
                            }
                            else
                                AtlUpdcheck = 'false'; 
                        }
                        else if (ProdMetrlist.size() == 0 && selectedProdMetrics != null && selectedProdMetrics == 'Yes')
                            AtlUpdcheck = 'false'; 
                        else
                            AtlUpdcheck = 'true';
                        
                        if (AtlUpdcheck == 'true'){
                            if(atl.containsKey(addrCatA.account__c)){
                                atlToAdd = atl.get(addrCatA.account__c); 
                                if(!atlToAdd.Territory_To_Add_vod__c.contains(terrmap))    
                                    atlToAdd.Territory_To_Add_vod__c = atlToAdd.Territory_To_Add_vod__c + terrmap + ';';                           
                                atl.remove(addrCatA.account__c);
                                atl.put(addrCatA.account__c,atlToAdd);
                            }else{                  
                                atlToAdd = new Account_Territory_Loader_vod__c();
                                atlToAdd.Account_vod__c = addrCatA.account__c;
                                atlToAdd.External_ID_vod__c = addrCatA.account__c;
                                atlToAdd.Territory_To_Add_vod__c =  ';'+terrmap+';';                        
                                atl.put(addrCatA.account__c,atlToAdd);                                        
                            }
                        }
                    }
                }
            }
            
            List<Account> AccCatC = [select id,Territory_Processed__c From account where category__c = 'B' and Territory_Processed__c = false];
            if(atl.isEmpty()){
                JobStatus = 'Success';
                JobError.add('No Speciality(Cat B) category ATL records were found to upsert of ' +AccCatC.size() +' Accounts for given criteria');
                ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,'No Speciality(Cat B) category ATL records were found to upsert of ' +AccCatC.size() +' Accounts for given criteria.Thank you!'));
            }
            if(!atl.isEmpty()){
                if(previewATL){
                    for(Account_Territory_Loader_vod__c ATLRec:atl.values()){
                        
                        ATLPrevRec = new Account_Territory_Preview__c();
                        ATLPrevRec.Account__c = ATLRec.Account_vod__c;
                        ATLPrevRec.Territory_To_Add__c = ATLRec.Territory_To_Add_vod__c;
                        ATLPrevRec.ATL_Job_Detail__c = JobId;
                        ATLPrevRec.Status__c = 'Review Pending';
                        ATLPrev.add(ATLPrevRec);
                    }
                    insert ATLPrev;
                    JobStatus = 'Review Pending';
                    JobError.add(atl.size() + ' Speciality(Cat B) category ATL Preview records Upserted of ' +AccCatC.size() +' Accounts'+  '\n');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,atl.size() + ' Speciality(Cat B) category ATL Preview records Upserted of ' +AccCatC.size() +' Accounts.Please Review the details and confirm.Thank you!'));
                }
                else
                {  
                    List<Database.upsertResult>  lstUpsertList = new List<Database.upsertResult>();
                    lstUpsertList.addall(Database.upsert(atl.values(),ExternalId,false));
                    for(Database.UpsertResult upsertOpertion : lstUpsertList){
                        if(!upsertOpertion.isSuccess()){
                            saveErrors.addAll(upsertOpertion.getErrors());
                        }
                    }
                    JobStatus = 'Success';
                    JobError.add(atl.size() + ' Speciality(Cat B) category ATL records Upserted of ' +AccCatC.size() +' Accounts'+  '\n');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,atl.size() + ' Speciality(Cat B) category ATL records Upserted of ' +AccCatC.size() +' Accounts.Thank you!'));
                    
                    
                    List<Account> AccUpdate = new List<Account>();
                    
                    for(Account acc1:AccCatC){
                        if(atl.containsKey(acc1.id)){
                            acc1.Territory_Processed__c = true;
                            AccUpdate.add(acc1);
                        }
                    }
                    if(!AccUpdate.isEmpty()){
                        update AccUpdate;
                    }
                }
                if(!saveErrors.isEmpty()){
                    List<Error_Log__c> errorList = new List<Error_Log__c>();
                    for(Database.Error err : saveErrors){
                        Error_Log__c errorLog = new Error_Log__c();
                        errorLog.Error_Details__c=err.getMessage();
                        errorLog.Specialty__c = 'ATLGeneratorNew Speciality Upsert Operation';
                        errorList.add(errorLog);
                    }
                    if(!errorList.isEmpty()){
                        insert errorList;
                    }
                }   
            }    
        }catch(exception e){
            JobStatus = 'Failure';
            JobError.add(e.getMessage());
            ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,e.getMessage()));
            Error_Log__c errorLog = new Error_Log__c();
            errorLog.Error_Details__c = e.getMessage();
            errorLog.Specialty__c = 'ATLGeneratorNew Speciality';
            insert errorLog;
        }
    }
    
    public void geo(){
        Map<String,String> mappings = new Map<String,String>();
        String speciality = '';
        String oldSpeciality = '';
        String details = '';        
        List<String> toAppend = new List<String>();
        Schema.SObjectField ExternalId = Account_Territory_Loader_vod__c.Fields.External_ID_vod__c;//change
        List<Database.Error> saveErrors = new List<Database.Error>();//change
        ATLPrev = new list<Account_Territory_Preview__c>();
        Try{
            //Geo Speciality Record query
            String GQuery1 = 'SELECT Name,Terr_Name__c,Zip__c,Country__c FROM Geo_Specialty_Terr__c where recordtype.name = \'Geo\' and Zip__c != null';
            String GQuery2 = '';
            if(selectedCountry != null && selectedCountry != 'All')
                GQuery2 = ' and Country__c = :selectedCountry';
            else
                GQuery2='';
            String Geo_Spc_Query = GQuery1 + GQuery2;
            
            list<Geo_Specialty_Terr__c> GeoSpc = Database.query(Geo_Spc_Query);
            
            for(Geo_Specialty_Terr__c gst1 : GeoSpc){
                list<String> lstZipcode = gst1.Zip__c.split(',');
                for (string zip: lstZipcode){
                    mappings.put(zip.toLowerCase(),gst1.Terr_Name__c);
                }
            }
            String accSpeciality = '';
            String terName = '';
            Map<ID, Account_Territory_Loader_vod__c> atl = new Map<ID, Account_Territory_Loader_vod__c>();
            Account_Territory_Loader_vod__c atlToAdd;        
            List<String> specialityMappings =  new List<String>();
            integer zipCode, accZip;  
            
            
            //Account Query builder        
            String Query1 = 'SELECT zip_vod__c, account_vod__c, account_vod__r.category__c,Country_vod__c,account_vod__r.Territory_Processed__c FROM Address_vod__c where account_vod__r.category__c = \'C\' and inactive_vod__c = false and account_vod__r.Territory_Processed__c = false';
            String Query2 = '';
            if(selectedCountry != null && selectedCountry != 'All')
                Query2 = ' and Country_vod__c = :AddrCountry';
            else
                Query2='';
            String Act_Query = Query1 + Query2;
            
            
            list<Schema.Address> Act = Database.query(Act_Query);
            
            //Consideration of Product Segment Check
            if (selectedProdMetrics != null && selectedProdMetrics == 'Yes'){
                for(Schema.Address addrCatA: Act){
                    ActIdsProdMtr.add(addrCatA.account__c);
                }
               // ProdMetrlist = ProdMetricsResult(ActIdsProdMtr);
            }
            
            for(Schema.Address accountCatA : Act){
                String Zipcde = accountCatA.zipCode__c;
                if (Zipcde.length() < 5)
                    Zipcde = Zipcde.leftPad(5,'0');
                else
                    Zipcde = Zipcde.substring(0,5);
                
                if(mappings.containsKey(Zipcde.toLowerCase())){
                    terName = mappings.get(Zipcde);
                    //Consideration of Product Segment Check
                    if (ProdMetrlist != null && selectedProdMetrics != null && selectedProdMetrics == 'Yes'){
                        String ProdMetricTerrList = ProdMetrlist.get(accountCatA.account__c);
                        if (ProdMetricTerrList != null && ProdMetricTerrList.length() > 0 && ProdMetricTerrList.contains(terName)){
                            AtlUpdcheck = 'true';
                        }
                        else
                            AtlUpdcheck = 'false'; 
                    }
                    else if (ProdMetrlist.size() == 0 && selectedProdMetrics != null && selectedProdMetrics == 'Yes')
                        AtlUpdcheck = 'false'; 
                    else
                        AtlUpdcheck = 'true';
                    
                    
                    if (AtlUpdcheck == 'true'){
                        
                        if(atl.containsKey(accountCatA.account__c)){
                            atlToAdd = atl.get(accountCatA.account__c); 
                            if(!atlToAdd.Territory_To_Add_vod__c.contains(mappings.get(Zipcde.toLowerCase())))  
                                atlToAdd.Territory_To_Add_vod__c = atlToAdd.Territory_To_Add_vod__c + mappings.get(Zipcde.toLowerCase()) + ';';                           
                            atl.remove(accountCatA.account__c);
                            atl.put(accountCatA.account__c,atlToAdd);
                        }else{
                            atlToAdd = new Account_Territory_Loader_vod__c();
                            atlToAdd.Account_vod__c = accountCatA.account__c;
                            atlToAdd.External_ID_vod__c = accountCatA.account__c;
                            atlToAdd.Territory_To_Add_vod__c =  ';'+mappings.get(Zipcde.toLowerCase())+';';                        
                            atl.put(accountCatA.account__c,atlToAdd);                                                            
                        }
                    }
                }
            }
            
            List<Account> AccCatC = [select id,Territory_Processed__c From account where category__c = 'C' and Territory_Processed__c = false];
            if(atl.isEmpty()){
                JobStatus = 'Success';
                JobError.add('No Geo(Cat C) category ATL records were found to upsert of ' +AccCatC.size() +' Accounts for given criteria');   
                ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,' No Geo(Cat C) category ATL records were found to upsert of ' +AccCatC.size() +' Accounts for given criteria.Thank you!'));
            }
            
            if(!atl.isEmpty()){
                //upsert atl.values() External_ID_vod__c;
                //New Code Manikanta 
                if(previewATL){
                    for(Account_Territory_Loader_vod__c ATLRec:atl.values()){
                        
                        ATLPrevRec = new Account_Territory_Preview__c();
                        ATLPrevRec.Account__c = ATLRec.Account_vod__c;
                        ATLPrevRec.Territory_To_Add__c = ATLRec.Territory_To_Add_vod__c;
                        //ATLPrevRec.ATL_Job_Detail__c = 'a4YS00000016I6cMAE';
                        ATLPrevRec.ATL_Job_Detail__c = JobId;
                        ATLPrevRec.Status__c = 'Review Pending';
                        ATLPrev.add(ATLPrevRec);
                    }
                    insert ATLPrev;
                    JobStatus = 'Review Pending';
                    JobError.add(atl.size() + ' Geo (Cat C) category ATL Preview records Upserted of ' +AccCatC.size() +' Accounts'+  '\n');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,atl.size() + ' Geo(Cat C) category ATL Preview records Upserted of ' +AccCatC.size() +' Accounts.Please Review the details and confirm.Thank you!'));
                }
                else
                {
                    List<Database.upsertResult>  lstUpsertList = new List<Database.upsertResult>();
                    lstUpsertList.addall(Database.upsert(atl.values(),ExternalId,false));
                    for(Database.UpsertResult upsertOpertion : lstUpsertList){
                        if(!upsertOpertion.isSuccess()){
                            saveErrors.addAll(upsertOpertion.getErrors());
                        }
                    }     
                    JobStatus = 'Success';
                    JobError.add(atl.size() + '  GEO(Cat C) category ATL records Upserted of ' +AccCatC.size() +' Accounts'+  '\n');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,atl.size() + '  GEO(Cat C) category ATL records Upserted of ' +AccCatC.size() +' Accounts.Thank you!'));
                    
                    
                    List<Account> AccUpdate = new List<Account>();
                    
                    for(Account acc1:AccCatC){
                        if(atl.containsKey(acc1.id)){
                            acc1.Territory_Processed__c = true;
                            AccUpdate.add(acc1);
                        }
                    }
                    if(!AccUpdate.isEmpty()){
                        update AccUpdate;
                    }
                }
                if(!saveErrors.isEmpty()){
                    List<Error_Log__c> errorList = new List<Error_Log__c>();
                    for(Database.Error err : saveErrors){
                        Error_Log__c errorLog = new Error_Log__c();
                        errorLog.Error_Details__c=err.getMessage();
                        errorLog.Specialty__c = 'ATLGeneratorNew Geo Upsert Operation';
                        errorList.add(errorLog);
                    }
                    if(!errorList.isEmpty()){
                        insert errorList;
                    }
                }
                
            }  
        }catch(exception e){
            JobStatus = 'Failure';
            JobError.add(e.getMessage());
            ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,e.getMessage()));
            Error_Log__c errorLog = new Error_Log__c();
            errorLog.Error_Details__c = e.getMessage();
            errorLog.Specialty__c = 'ATLGeneratorNew Geo';
            insert errorLog;
        }
    }
    
    /*
    public void parent(){
        Map<String,String> parentATLMappings = new Map<String,String>();
        Map<ID, Account_Territory_Loader_vod__c> atl = new Map<ID, Account_Territory_Loader_vod__c>();
        Account_Territory_Loader_vod__c atlToAdd;
        Schema.SObjectField ExternalId = Account_Territory_Loader_vod__c.Fields.External_ID_vod__c;//change
        List<Database.Error> saveErrors = new List<Database.Error>();//change
        ATLPrev = new list<Account_Territory_Preview__c>();
        
        Try{
            for(Account_Territory_Loader_vod__c parentATL : [SELECT Account_vod__c,Territory_vod__c,Territory_To_Add_vod__c FROM Account_Territory_Loader_vod__c where account_vod__c in (SELECT Parent_Account_vod__c FROM Child_Account_vod__c where Child_Account_vod__r.Hierarchy__c = 'Assign_HCP')]){
                parentATLMappings.put(parentATL.Account_vod__c,parentATL.Territory_vod__c);
            }
            for(Child_Account_vod__c accountCatD : [SELECT Child_Account_vod__c,Parent_Account_vod__c FROM Child_Account_vod__c where Child_Account_vod__r.Hierarchy__c = 'Assign_HCP' and Child_Account_vod__r.Hierarchy_Processed__c = false]){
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
            
            List<Account> AccCatC = [select id,Territory_Processed__c From account where Hierarchy__c = 'Assign_HCP' and Hierarchy_Processed__c = false];
            if(atl.isEmpty()){
                JobStatus = 'Success';
                JobError.add('No Parent(Cat D) category ATL records were found to upsert of ' +AccCatC.size() +' Accounts for given criteria'+  '\n');
                ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,'No Speciality(Cat D) category ATL records were found to upsert of ' +AccCatC.size() +' Accounts for given criteria.Thank you!'));
            }
            
            if(!atl.isEmpty()){
                if(previewATL){
                    for(Account_Territory_Loader_vod__c ATLRec:atl.values()){
                        ATLPrevRec = new Account_Territory_Preview__c();
                        ATLPrevRec.Account__c = ATLRec.Account_vod__c;
                        ATLPrevRec.Territory_To_Add__c = ATLRec.Territory_To_Add_vod__c;
                        //ATLPrevRec.ATL_Job_Detail__c = 'a4YS00000016I6cMAE';
                        ATLPrevRec.ATL_Job_Detail__c = JobId;
                        ATLPrevRec.Status__c = 'Review Pending';
                        ATLPrev.add(ATLPrevRec);
                    }
                    insert ATLPrev;
                    JobStatus = 'Review Pending';
                    JobError.add(atl.size() + ' Parent(Cat D) category ATL Preview records Upserted of ' +AccCatC.size() +' Accounts'+  '\n');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,atl.size() + ' Parent(Cat D) category ATL Preview records Upserted of ' +AccCatC.size() +' Accounts.Please Review the details and confirm.Thank you!'));
                }
                else
                {  
                    List<Database.upsertResult>  lstUpsertList = new List<Database.upsertResult>();
                    lstUpsertList.addall(Database.upsert(atl.values(),ExternalId,false));
                    for(Database.UpsertResult upsertOpertion : lstUpsertList){
                        if(!upsertOpertion.isSuccess()){
                            saveErrors.addAll(upsertOpertion.getErrors());
                        }
                    }
                    
                    JobStatus = 'Success';
                    JobError.add(atl.size() + ' Parent(Cat D) category ATL records Upserted of ' +AccCatC.size() +' Accounts'+  '\n');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,atl.size() + ' Parent(Cat D) category ATL records Upserted of ' +AccCatC.size() +' Accounts.Thank you!'));
                    
                    
                    List<Account> AccUpdate = new List<Account>();
                    
                    for(Account acc1:AccCatC){
                        if(atl.containsKey(acc1.id)){
                            acc1.Hierarchy_Processed__c = true;
                            AccUpdate.add(acc1);
                        }
                    }
                    if(!AccUpdate.isEmpty()){
                        update AccUpdate;
                    }
                }
                if(!saveErrors.isEmpty()){
                    List<Error_Log__c> errorList = new List<Error_Log__c>();
                    for(Database.Error err : saveErrors){
                        Error_Log__c errorLog = new Error_Log__c();
                        errorLog.Error_Details__c=err.getMessage();
                        errorLog.Specialty__c = 'ATLGeneratorNew parent Upsert Operation';
                        errorList.add(errorLog);
                    }
                    if(!errorList.isEmpty()){
                        insert errorList;
                    }
                }
                
            }
        }catch(exception e){
            JobStatus = 'Failure';
            JobError.add(e.getMessage());
            ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,e.getMessage()));
            Error_Log__c errorLog = new Error_Log__c();
            errorLog.Error_Details__c = e.getMessage();
            errorLog.Specialty__c = 'ATLGeneratorNew parent';
            insert errorLog;
        }
    }
    
    public void child(){
        Map<String,String> childATLMappings = new Map<String,String>();
        Map<ID, Account_Territory_Loader_vod__c> atl = new Map<ID, Account_Territory_Loader_vod__c>();
        Account_Territory_Loader_vod__c atlToAdd;
        Schema.SObjectField ExternalId = Account_Territory_Loader_vod__c.Fields.External_ID_vod__c;//change
        List<Database.Error> saveErrors = new List<Database.Error>();//change
        ATLPrev = new list<Account_Territory_Preview__c>();
        
        Try{
            for(Account_Territory_Loader_vod__c childATL : [SELECT Account_vod__c,Territory_vod__c,Territory_To_Add_vod__c FROM Account_Territory_Loader_vod__c where account_vod__c in (SELECT Child_Account_vod__c FROM Child_Account_vod__c where Parent_Account_vod__r.Hierarchy__c = 'Assign_HCO')]){
                childATLMappings.put(childATL.Account_vod__c,childATL.Territory_vod__c);
            }
            for(Child_Account_vod__c accountCatE : [SELECT Child_Account_vod__c,Parent_Account_vod__c FROM Child_Account_vod__c where Parent_Account_vod__r.Hierarchy__c = 'Assign_HCO' and Parent_Account_vod__r.Hierarchy_Processed__c = false]){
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
            
            List<Account> AccCatC = [select id,Territory_Processed__c From account where Hierarchy__c = 'Assign_HCO' and Hierarchy_Processed__c = false];
            if(atl.isEmpty()){
                JobStatus = 'Success';
                JobError.add('No Child(Cat D) category ATL records were found to upsert of ' +AccCatC.size() +' Accounts for given criteria'+  '\n');
                ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,'No Speciality(Cat E) category ATL records were found to upsert of ' +AccCatC.size() +' Accounts for given criteria.Thank you!'));
            }
            
            if(!atl.isEmpty()){
                if(previewATL){
                    for(Account_Territory_Loader_vod__c ATLRec:atl.values()){
                        ATLPrevRec = new Account_Territory_Preview__c();
                        ATLPrevRec.Account__c = ATLRec.Account_vod__c;
                        ATLPrevRec.Territory_To_Add__c = ATLRec.Territory_To_Add_vod__c;
                        //ATLPrevRec.ATL_Job_Detail__c = 'a4YS00000016I6cMAE';
                        ATLPrevRec.ATL_Job_Detail__c = JobId;
                        ATLPrevRec.Status__c = 'Review Pending';
                        ATLPrev.add(ATLPrevRec);
                    }
                    insert ATLPrev;
                    JobStatus = 'Review Pending';
                    JobError.add(atl.size() + ' Child(Cat E) category ATL Preview records Upserted of ' +AccCatC.size() +' Accounts'+  '\n');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,atl.size() + ' Parent(Cat D) category ATL Preview records Upserted of ' +AccCatC.size() +' Accounts.Please Review the details and confirm.Thank you!'));
                }
                else
                {  
                    List<Database.upsertResult>  lstUpsertList = new List<Database.upsertResult>();
                    lstUpsertList.addall(Database.upsert(atl.values(),ExternalId,false));
                    for(Database.UpsertResult upsertOpertion : lstUpsertList){
                        if(!upsertOpertion.isSuccess()){
                            saveErrors.addAll(upsertOpertion.getErrors());
                        }
                    }
                    
                    JobStatus = 'Success';
                    JobError.add(atl.size() + ' Child(Cat E) category ATL records Upserted of ' +AccCatC.size() +' Accounts'+  '\n');
                    ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,atl.size() + ' Child(Cat E) category ATL records Upserted of ' +AccCatC.size() +' Accounts.Thank you!'));
                    
                    
                    List<Account> AccUpdate = new List<Account>();
                    
                    for(Account acc1:AccCatC){
                        if(atl.containsKey(acc1.id)){
                            acc1.Hierarchy_Processed__c = true;
                            AccUpdate.add(acc1);
                        }
                    }
                    if(!AccUpdate.isEmpty()){
                        update AccUpdate;
                    }
                }
                if(!saveErrors.isEmpty()){
                    List<Error_Log__c> errorList = new List<Error_Log__c>();
                    for(Database.Error err : saveErrors){
                        Error_Log__c errorLog = new Error_Log__c();
                        errorLog.Error_Details__c=err.getMessage();
                        errorLog.Specialty__c = 'ATLGeneratorNew child Upsert Operation';
                        errorList.add(errorLog);
                    }
                    if(!errorList.isEmpty()){
                        insert errorList;
                    }
                }
                
            }
        }catch(exception e){
            JobStatus = 'Failure';
            JobError.add(e.getMessage());
            ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,e.getMessage()));
            Error_Log__c errorLog = new Error_Log__c();
            errorLog.Error_Details__c = e.getMessage();
            errorLog.Specialty__c = 'ATLGeneratorNew child';
            insert errorLog;
        }
    }
    
    public static Map<Id, String> ProdMetricsResult (list<Id> Accountids){
        // list<id> AcctIds = new list<id>();
        //AcctIds.add('001S000001Vt1peIAB');
        //AcctIds.add('001S000001Vt1sJIAR');
        Map<Id,String> ActProdMetr = new map<Id,String>();
        Map<Id,string> ProdOwnerId = new map<Id,string>();
        Map<Id, string> OwnerTerrname = new map<Id, string>();
        Map<Id, String> ActTerrList = new map<Id, string>();
        Id NewVal;
        Id OldVal;
        list<String> toAppend;
        string details;
        //List<String> Terrlst = new List<String>();
        //String Terrlst = '';
        
        
        //Fetch UserIdlist for all products of Account
        list<Product_Metrics_vod__c> ProdMetrRec = [SELECT id,Account_vod__c,Name,Products_vod__c,Segment__c FROM Product_Metrics_vod__c where Account_vod__c IN :Accountids and Segment__c != 'inactive' order by Account_vod__c];
        
        for(Product_Metrics_vod__c ProdMetr : ProdMetrRec){
            NewVal = ProdMetr.Account_vod__c;            
            if((OldVal != null) && (NewVal == OldVal)){
                ActProdMetr.put(OldVal,details);
                details = details + ProdMetr.Products_vod__c+';';
            }else{
                details = ProdMetr.Products_vod__c+';';                            
                
            }	
            OldVal = NewVal;          
        }
        ActProdMetr.put(OldVal,details);
        system.debug('Account Product mappings: '+ ActProdMetr);
        
        
        //Fetch ownerids all products 
        list<My_Setup_Products_vod__c> MysetProd = [SELECT Id,Name,Ownerid,Product_vod__c FROM My_Setup_Products_vod__c order by Product_vod__c];
        if(MysetProd.size() > 0){
            for (My_Setup_Products_vod__c MysetProdrec : MysetProd)
            {                   
                
                NewVal = MysetProdrec.Product_vod__c;            
                if((OldVal != null) && (NewVal == OldVal)){
                    ProdOwnerId.put(OldVal,details);
                    details = details + MysetProdrec.Ownerid+';';
                }else{
                    details = MysetProdrec.Ownerid+';';                            
                    
                }	
                OldVal = NewVal;          
            }
            
            ProdOwnerId.put(OldVal,details);
        }
        
        system.debug('Product Ownerid mappings: '+ ProdOwnerId);
        system.debug('Product Ownerid mappings size: '+ ProdOwnerId.size());
        
        //Fetch Territorynames all owners 
        list<UserTerritory2Association> UserTerrRec  = [SELECT Id,RoleInTerritory2,Territory2.name,UserId FROM UserTerritory2Association order by UserId];
        if(UserTerrRec.size() > 0){
            for (UserTerritory2Association UserTerr: UserTerrRec)
            {                   
                
                NewVal = UserTerr.UserId;            
                if((OldVal != null) && (NewVal == OldVal)){
                    OwnerTerrname.put(OldVal,details);
                    details = details + UserTerr.Territory2.name+';';
                }else{
                    details = UserTerr.Territory2.name+';';                            
                    
                }	
                OldVal = NewVal;          
            }
            
            OwnerTerrname.put(OldVal,details);
        }
        system.debug('UserTerr Rec Details: ' + OwnerTerrname);
        
        
        //Build a map of accountid, Territorynamelist
        for (Id AcctId: ActProdMetr.keyset()){
            String Terrlst = '';
            list<Id> lstProdid = ActProdMetr.get(AcctId).split(';');
            for (id Prodid: lstProdid){
                system.debug('Prodlist:' + Prodid);
                String Ownerlist = ProdOwnerId.get(Prodid);
                if(Ownerlist != null ){
                    list<Id> lstownerid = Ownerlist.split(';');
                    for (id Ownrid: lstownerid){
                        system.debug('ownerlist:' + Ownrid + 'For Prod: ' + Prodid);
                        if (OwnerTerrname.get(Ownrid) != null){
                            list<string> terrnamelst = OwnerTerrname.get(Ownrid).split(';');
                            system.debug('ownerlist:' + Ownrid + 'For Terrlist: ' + terrnamelst);
                            for (string  terrname: terrnamelst){
                                
                                if((Terrlst != null) && (!Terrlst.contains(terrname)))
                                    Terrlst = Terrlst + terrname+';';
                                else
                                    //Terrlst.add(terrname + ';');
                                    Terrlst = terrname + ';';   
                            }
                        }
                    }
                }
            }
            
            ActTerrList.put(AcctId, Terrlst);
        }
        
        system.debug('Acct TerrList:' + ActTerrList);
        return ActTerrList;
    } 
    */
    public static void sendNotificationOnJobExecution(id ATLId, id contid, id EmailId){
        
        String[] toAddresses = new String[] {'snagaraju@framesol.com'};
            String[] ccAddresses = new String[] {'snagaraju@framesol.com'};
                
                Messaging.SingleEmailMessage message = new  Messaging.SingleEmailMessage();
        
        message.setTargetObjectId(contid); 
        message.setToAddresses(toAddresses);
        message.setCcAddresses(ccAddresses);
        message.setSenderDisplayName('Company Support'); 
        message.setReplyTo('no-reply@company.com');
        message.setUseSignature(false); 
        message.setBccSender(false); 
        message.setSaveAsActivity(false); 
        // EmailTemplate emailTemplate = [Select Id,Subject,Description,HtmlValue,DeveloperName,Body from EmailTemplate where name = 'ATL Job: ATL Job Execution Results'];
        message.setTemplateID(EmailId); 
        message.setWhatId(ATLId); //This is important for the merge fields in template to work
        
        Messaging.SingleEmailMessage[] messages = new List<Messaging.SingleEmailMessage> {message};
            Messaging.SendEmailResult[] results = Messaging.sendEmail(messages);
        
        if (results[0].success) 
        {
            System.debug('The email was sent successfully.');
        } else {
            System.debug('The email failed to send: ' +  results[0].errors[0].message);
        }
    }
    
    public void RealignTerritory(){
        
        Map<String,List<String>> mappings = new Map<String,List<String>>();
        String accId = '';
        String oldaccId = '';
        String details = '';        
        List<String> toAppend = new List<String>();
        //Account Record query
        list<Schema.Address> InactAdd = [SELECT zipCode__c, account__c,account__r.category__c FROM Address where ((account__r.category__c in ('A','C'))) order by account__c ];
        Map<Id,List<String>> AddrTerr = new Map<Id,List<String>>();
        String detailsTerr = ''; 
        List<String> toAppendTerr = new List<String>();    
        
        list<Schema.Address> InactDelAddr = [SELECT Id,name,zipCode__c,isDeleted,account__r.category__c,account__c FROM Address  where ((isDeleted = true)) ALL ROWS];
        list<Geo_Specialty_Terr__c> GeoSpecRuleTerr = [SELECT id,Name,Terr_Name__c,Zip__c,Country__c,recordtype.name,zip_from__c,zip_to__c FROM Geo_Specialty_Terr__c where recordtype.name in ('Geo','Geo_speciality') and ((Zip__c != null) 
                                                                                                                                                                                                                             OR  (zip_from__c != null and zip_to__c != null))];
        List<Id> InactDelId = new List<Id>();
        for(Schema.Address actDel : InactDelAddr){
            InactDelId.add(actDel.account__c);
        }
        
        for(Schema.Address actAdd : InactAdd){
            accId = actAdd.account__c;
            if(InactDelId.contains(accId)){
                if(oldaccId.length()!=0 && (!accId.equalsIgnoreCase(oldaccId))){
                    mappings.put(oldaccId,toAppend);
                    toAppend = new List<String>();
                    details = actAdd.zipCode__c;            
                    toAppend.add(details);
                }else{
                    details = actAdd.zipCode__c;            
                    toAppend.add(details);
                }	
                oldaccId = accId; 
            } 
        }
        mappings.put(oldaccId,toAppend);
        
        for (Schema.Address InDelRec: InactDelAddr){
            toAppendTerr = new List<String>();
            string accIdtocheck = InDelRec.account__c;
            if(mappings.containsKey(accIdtocheck)){
                String ActCategory;
                if (InDelRec.account__r.category__c == 'A'){
                    ActCategory = 'Geo_speciality';
                    for(Geo_Specialty_Terr__c GeoSpeRec: GeoSpecRuleTerr){
                        String accAddCheck = 'true';
                        if (GeoSpeRec.recordtype.name == ActCategory){
                            for(String zipmap : mappings.get(accIdtocheck)){
                                if(zipmap.isNumeric()){
                                    if((zipmap == GeoSpeRec.Zip__c) || (Integer.valueof(zipmap) >= GeoSpeRec.zip_from__c && Integer.valueof(zipmap) <= GeoSpeRec.zip_to__c)){
                                        accAddCheck = 'false';
                                    }
                                }
                                else{
                                    if((zipmap == GeoSpeRec.Zip__c)){
                                        accAddCheck = 'false';
                                    }   
                                }
                            }
                            if(accAddCheck == 'true'){
                                if (InDelRec.zipCode__c != null && InDelRec.zipCode__c != ''){
                                    if(InDelRec.zipCode__c.isNumeric()){
                                        if((InDelRec.zipCode__c == GeoSpeRec.Zip__c) || (Integer.valueof(InDelRec.zipCode__c) >= GeoSpeRec.zip_from__c && Integer.valueof(InDelRec.zipCode__c) <= GeoSpeRec.zip_to__c)){
                                            if(AddrTerr.containsKey(InDelRec.Id)){
                                                toAppendTerr = new List<String>();
                                                detailsTerr = detailsTerr + ';'+ GeoSpeRec.Terr_Name__c ;
                                                toAppendTerr.add(detailsTerr);
                                                AddrTerr.Remove(InDelRec.Id);
                                                AddrTerr.put(InDelRec.Id,toAppendTerr);
                                            }
                                            else{
                                                detailsTerr = GeoSpeRec.Terr_Name__c;
                                                toAppendTerr.add(detailsTerr);
                                                AddrTerr.put(InDelRec.Id,toAppendTerr);
                                            }
                                        }
                                        
                                    }
                                    else{
                                        if((InDelRec.zipCode__c == GeoSpeRec.Zip__c)){
                                            detailsTerr = GeoSpeRec.Terr_Name__c;
                                            toAppendTerr.add(detailsTerr);
                                            AddrTerr.put(InDelRec.Id,toAppendTerr);
                                        }   
                                    }
                                }
                            } 
                        }
                    }
                }
                if (InDelRec.account__r.category__c == 'C'){
                    ActCategory = 'Geo';
                    for(Geo_Specialty_Terr__c GeoSpeRec: GeoSpecRuleTerr){
                        String accAddCheck = 'true';
                        if (GeoSpeRec.recordtype.name == ActCategory){
                            for(String zipmap : mappings.get(accIdtocheck)){
                                if(zipmap.isNumeric()){
                                    if((zipmap == GeoSpeRec.Zip__c) || (Integer.valueof(zipmap) >= GeoSpeRec.zip_from__c && Integer.valueof(zipmap) <= GeoSpeRec.zip_to__c)){
                                        accAddCheck = 'false';
                                    }
                                }
                                else{
                                    if((zipmap == GeoSpeRec.Zip__c)){
                                        accAddCheck = 'false';
                                    }   
                                }
                            }
                            if(accAddCheck == 'true'){
                                if (InDelRec.zipCode__c != null && InDelRec.zipCode__c != ''){
                                    if(InDelRec.zipCode__c.isNumeric()){
                                        if((InDelRec.zipCode__c == GeoSpeRec.Zip__c) || (Integer.valueof(InDelRec.zipCode__c) >= GeoSpeRec.zip_from__c && Integer.valueof(InDelRec.zipCode__c) <= GeoSpeRec.zip_to__c)){
                                            detailsTerr = GeoSpeRec.Terr_Name__c;
                                            toAppendTerr.add(detailsTerr);
                                            AddrTerr.put(InDelRec.Id,toAppendTerr);
                                        }
                                        
                                    }
                                    else{
                                        if((InDelRec.zipCode__c == GeoSpeRec.Zip__c)){
                                            detailsTerr = GeoSpeRec.Terr_Name__c;
                                            toAppendTerr.add(detailsTerr);
                                            AddrTerr.put(InDelRec.Id,toAppendTerr);
                                        }   
                                    }
                                }
                            } 
                        }
                    }
                } 
            }   
        }
        
        
        //Removal of Terr of Inactivated or Deleted address from its account
        Map<ID, Account_Territory_Loader_vod__c> atl = new Map<ID, Account_Territory_Loader_vod__c>();
        Account_Territory_Loader_vod__c atlToAdd;
        Schema.SObjectField ExternalId = Account_Territory_Loader_vod__c.Fields.External_ID_vod__c;
        for (Schema.Address InDelRecd: InactDelAddr){
            if(AddrTerr.containsKey(InDelRecd.id)){
                for(String terrem : AddrTerr.get(InDelRecd.id)){
                    if(atl.containsKey(InDelRecd.account__c)){
                        atlToAdd = atl.get(InDelRecd.account__c); 
                        if(!atlToAdd.Territory_To_drop_vod__c.contains(terrem))    
                            atlToAdd.Territory_To_drop_vod__c = atlToAdd.Territory_To_drop_vod__c  + ';'+ terrem;                           
                        atl.remove(InDelRecd.account__c);
                        atl.put(InDelRecd.account__c,atlToAdd);
                    }else{                   
                        atlToAdd = new Account_Territory_Loader_vod__c();
                        atlToAdd.Account_vod__c = InDelRecd.account__c;
                        atlToAdd.External_ID_vod__c = InDelRecd.account__c;
                        atlToAdd.Territory_To_drop_vod__c =  terrem+';';                        
                        atl.put(InDelRecd.account__c,atlToAdd);                                       
                    }
                }
            }
        }
        
        if(!atl.isEmpty()){
            List<Database.upsertResult>  lstUpsertList = new List<Database.upsertResult>();
            lstUpsertList.addall(Database.upsert(atl.values(),ExternalId,false));
            ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,'Accounts of Inactivated or Deleted address are realigned with appropriate Territories.Thank you!'));
        }
        
    }
    
    
    
}