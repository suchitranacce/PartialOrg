@isTest
public class ATAGeneratorNewTest {
    
    @isTest static void specialityTest(){
     /*   Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet); */
        
        //For Specialty Method
        //Insert Account
        Id accrecId = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecId);
        Account acc = new Account();
        acc.RecordtypeId = accrecId;
        acc.Name = 'Test 0135';
        acc.Category__c = 'B';
        acc.Specialty__c = 'Oncology';
        acc.Rule_Territory_List__c = 'Dermatology;Oncology;';
        //acc.External_ID_vod__c = '30000156';
        //acc.Do_Not_Create_Child_Account__c = true;
        Insert acc;
        string accId = acc.Id;
        
        //Insert Address
        Schema.Address add = new Schema.Address();
        // add.External_ID_vod__c = '30000155';
        add.Account__c = acc.Id;
        add.Street = 'Hyderabad';
        add.ZipCode__c = 'ABCD';
        Insert add;
        
        //Insert ATL
        Account_Territory_Alignment__c atlI = new Account_Territory_Alignment__c();
        atlI.External_ID__c = acc.Id;
        //atlI.Territory_vod__c = ';Cardiology;';
        Insert atlI;
        
        
        //Insert speciality
        Id trecId = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geos = new Geo_Specialty_Terr__c();
        geos.RecordTypeId = trecId;
        geos.Name = 'Cardiology_Speciality';
        geos.Terr_Name__c = 'Cardiology';
        geos.Specialty__c = 'Cardiology';
        geos.Country__c = 'US';
        Insert geos;
        
        //Insert speciality
        Id trecId1 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geos1 = new Geo_Specialty_Terr__c();
        geos1.RecordTypeId = trecId1;
        geos1.Name = 'Dermatology';
        geos1.Terr_Name__c = 'Dermatology';
        geos1.Specialty__c = 'Oncology';
        geos1.Country__c = 'US';
        Insert geos1;
        
        //Insert speciality
        Id trecId2 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geos2 = new Geo_Specialty_Terr__c();
        geos2.RecordTypeId = trecId2;
        geos2.Name = 'Dermatology_2';
        geos2.Terr_Name__c = 'Oncology';
        geos2.Specialty__c = 'Oncology';
        geos2.Country__c = 'US';
        Insert geos2;
        
        ATAGeneratorNew ATLM = new ATAGeneratorNew();
        ATLM.previewATL = false;
        ATLM.speciality();
        string ATLQuery = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_ID__c = :accId';
        Account_Territory_Alignment__c atl = Database.query(ATLQuery);
        system.debug(atl);
        system.assertEquals(';Dermatology;Oncology;', atl.Territory_List__c);
        
        //Insert Account
        Id accrecId1 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecId1);
        Account acc1 = new Account();
        acc1.RecordtypeId = accrecId1;
        acc1.Name = 'Test 0136';
        acc1.Category__c = 'B';
        acc1.Specialty__c = 'Oncology';
        Insert acc1;
        string accId1 = acc1.Id;
        
        //Insert Address
        Schema.Address add1 = new Schema.Address();
        add1.Account__c = acc1.Id;
        add1.Street = 'Hyderabad';
        add1.ZipCode__c = 'ABCD';
        Insert add1;
        
        //Insert ATLp
        Id JobId;
        string JobCategory = 'Alignment based on Speciality only';
        string selectedCountry = 'US';
        string selectedProdMetrics = 'Yes';
        ATL_Job_Detail__c SubmittedJob = new ATL_Job_Detail__c(Job_Category__c =JobCategory,Status__c='In Progress',Country__c =selectedCountry,Product_Metrics_Check__c =selectedProdMetrics);
        insert SubmittedJob;
        JobId = SubmittedJob.id;
        Account_Territory_Preview__c atlIp = new Account_Territory_Preview__c();
        atlIp.Account__c = acc1.Id;
        atlIp.ATL_Job_Detail__c = JobId;
        Insert atlIp;
        
        //Insert ATL Job
        ATL_Job_Detail__c SubmittedJob1 = new ATL_Job_Detail__c(Job_Category__c ='Alignment based on Geo only',Status__c='In Progress');
        insert SubmittedJob1;
        Id JobId1 = SubmittedJob1.id;
        list<Id> Jobid2 = new list<Id>();
        Jobid2.add(JobId1);
        
        ATLM.previewATL = True;        
        ATLM.JobId = JobId1;
        ATLM.speciality();
        
        LoadATLLoader.LoadATL(Jobid2);        
       
        /*
        //ProdMetrics Check        
        //Insert Product
        product_vod__c NProd = new product_vod__c();
        NProd.name = 'Test Prod';
        insert NProd;
        
        //Insert Prod Metr
        Product_Metrics_vod__c ProdMtr = new Product_Metrics_vod__c();
        ProdMtr.Account__c = accId;
        ProdMtr.Products_vod__c = NProd.Id;
        insert ProdMtr; */
        
        user exuser = [select id from user limit 1];
        
       /* My_Setup_Products_vod__c MProdSetup = new My_Setup_Products_vod__c();
        MProdSetup.Product_vod__c = NProd.Id;
        MProdSetup.Ownerid = exuser.id;
        insert MProdSetup;
*/
        
        list<id> ActId = new list<id>();
        ActId.add(accId);
        ActId.add(accId1);
        Map<Id, String> ProdMetrlist = ATAGeneratorNew.ProdMetricsResult(ActId);
        
        
    }
    
    @isTest static void GeoTest(){
       /* Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet);
*/
        
        // For Geo Method
        //Insert Account
        Id accrecIdC = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdC);
        Account accC = new Account();
        accC.RecordtypeId = accrecIdC;
        accC.Name = 'Test 0C';
        accC.Category__c = 'C';
        accC.Rule_Territory_List__c = 'Oncology;East_Neuro;';
        accC.Specialty__c = 'Cardiology';
        Insert accC;
        string accIdC = accC.Id;
        
        //Insert Address
        Schema.Address addC = new Schema.Address();
        addC.Account__c = accC.Id;
        addC.Street = 'Hyderabad';
        addC.ZipCode__c = '7860';
        Insert addC;
        
        //Insert Address
        Schema.Address addC1 = new Schema.Address();
        addC1.Account__c = accC.Id;
        addC1.Street = 'Hyderabad';
        addC1.ZipCode__c = '11100';
        Insert addC1;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIC = new Account_Territory_Alignment__c();
        atlIC.External_ID__c = accC.Id;
        Insert atlIC;
        
        //Insert Geo
        Id trecIdC = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo').getRecordTypeId();
        Geo_Specialty_Terr__c geoc = new Geo_Specialty_Terr__c();
        geoc.RecordTypeId = trecIdC;
        geoc.Name = 'Oncology_geo';
        geoc.Terr_Name__c = 'Oncology';
        geoc.Zip__c = '07860';
        geoc.Country__c = 'US';
        Insert geoc;
        
        //Insert Geo
        Id trecIdC1 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo').getRecordTypeId();
        Geo_Specialty_Terr__c geoc1 = new Geo_Specialty_Terr__c();
        geoc1.RecordTypeId = trecIdC1;
        geoc1.Name = '111000_geo';
        geoc1.Terr_Name__c = 'East_Neuro';
        geoc1.Zip__c = '11100';
        geoc1.Country__c = 'US';
        Insert geoc1;
        
        ATAGeneratorNew ATLM = new ATAGeneratorNew();
        ATLM.previewATL = false;
        ATLM.Geo();
        string ATLQueryC = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_ID__c = :accIdC';
        Account_Territory_Alignment__c atlC = Database.query(ATLQueryC);
        system.debug(atlC);
        system.assertEquals(';Oncology;East_Neuro;', atlC.Territory_List__c);
        
        
        
        //Insert Account
        Id accrecIdC1 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdC1);
        Account accC1 = new Account();
        accC1.RecordtypeId = accrecIdC1;
        accC1.Name = 'Test 0C';
        accC1.Category__c = 'C';
        accC1.Specialty__c = 'Cardiology';
        Insert accC1;
        string accIdC1 = accC1.Id;
        
        //Insert Address
        Schema.Address addC2 = new Schema.Address();
        addC2.Account__c = accC1.Id;
        addC2.Street = 'Hyderabad';
        addC2.ZipCode__c = 'ABCD';
        Insert addC2;
        
        //Insert ATL Job
        ATL_Job_Detail__c SubmittedJob = new ATL_Job_Detail__c(Job_Category__c ='Alignment based on Geo only',Status__c='In Progress');
        insert SubmittedJob;
        Id JobId1 = SubmittedJob.id;
        
        ATLM.previewATL = True;
        ATLM.JobId = JobId1;
        ATLM.Geo();
        
        LoadATL.LoadATLMet(JobId1);
        
        /*
        //Update Account address as Inactive and execute Realign
        Schema.Address updAddr = [Select id,name,Account__c from Schema.Address where id = :addC1.id];
        updAddr.inactive_vod__c= true;
        update updAddr; */
        
        ATLM.RealignTerritory();
        
    }
    
    @isTest static void GeoSpecialtyTest(){
       /* Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet); */
        
        // For GeoSpeciality Method
        //Insert Account
        Id accrecIdA = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdA);
        Account accA = new Account();
        accA.RecordtypeId = accrecIdA;
        accA.Name = 'Test 0A';
        accA.Rule_Territory_List__c = 'North_Cardio;East_Derm;East_onco;NewYork;';
        accA.Category__c = 'A';
        accA.Specialty__c = 'Cardiology';
        Insert accA;
        string accIdA = accA.Id;
        
        //Insert Account
        Id accrecIdA2 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdA2);
        Account accA2 = new Account();
        accA2.RecordtypeId = accrecIdA;
        accA2.Name = 'Test 0A1';
        accA2.Rule_Territory_List__c = 'Pediatrics_geo_speciality_terr;';
        accA2.Category__c = 'A';
        accA2.Specialty__c = 'Pediatrics';
        Insert accA2;
        string accIdA2 = accA2.Id;
        
        
        //Insert Address
        Schema.Address addA = new Schema.Address();
        addA.Account__c = accA.Id;
        addA.Street = 'Hyderabad';
        addA.ZipCode__c = '07860';
        Insert addA;
        
        //Insert Address
        Schema.Address addA1 = new Schema.Address();
        addA1.Account__c = accA.Id;
        addA1.Street = 'Hyderabad';
        addA1.ZipCode__c = '44455';
        Insert addA1;
        
        //Insert Address
        Schema.Address addA3 = new Schema.Address();
        addA3.Account__c = accA2.Id;
        addA3.Street = 'Hyderabad';
        addA3.ZipCode__c = '13434';
        Insert addA3;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIA = new Account_Territory_Alignment__c();
        atlIA.External_ID__c = accA.Id;
        Insert atlIA;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIA2 = new Account_Territory_Alignment__c();
        atlIA2.External_ID__c = accA2.Id;
        Insert atlIA2;
        
        //Insert GeoSpecialty
        Id trecIdA = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa = new Geo_Specialty_Terr__c();
        geoa.RecordTypeId = trecIdA;
        geoa.Name = 'East_onco Geo';
        geoa.Specialty__c = 'Cardiology';
        geoa.Terr_Name__c = 'East_onco';
        geoa.Zip__c = '07860';
        geoa.Country__c = 'US';
        Insert geoa;
        
        //Insert GeoSpecialty
        Id trecIdA2 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa2 = new Geo_Specialty_Terr__c();
        geoa2.RecordTypeId = trecIdA2;
        geoa2.Name = 'North_Cardio';
        geoa2.Specialty__c = 'Cardiology';
        geoa2.Terr_Name__c = 'North_Cardio';
        geoa2.Zip_from__c = 0;
        geoa2.Zip_to__c = 46750;
        geoa2.Country__c = 'US';
        Insert geoa2;
        
        //Insert GeoSpecialty
        Id trecIdA1 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa1 = new Geo_Specialty_Terr__c();
        geoa1.RecordTypeId = trecIdA1;
        geoa1.Name = 'NewYork';
        geoa1.Specialty__c = 'Cardiology';
        geoa1.Terr_Name__c = 'NewYork';
        geoa1.Zip__c = '44455';
        geoa1.Country__c = 'US';
        Insert geoa1;
        
        //Insert GeoSpecialty
        Id trecIdA3 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa3 = new Geo_Specialty_Terr__c();
        geoa3.RecordTypeId = trecIdA3;
        geoa3.Name = 'Pediatrics_geo_speciality_terr';
        geoa3.Specialty__c = 'Pediatrics';
        geoa3.Terr_Name__c = 'Pediatrics_geo_speciality_terr';
        geoa3.Zip__c = '13433,12345';
        geoa3.Country__c = 'US';
        Insert geoa3;
        
        //Insert GeoSpecialty
        Id trecIdA4 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa4 = new Geo_Specialty_Terr__c();
        geoa4.RecordTypeId = trecIdA4;
        geoa4.Name = 'Neurology';
        geoa4.Specialty__c = 'Pediatrics';
        geoa4.Terr_Name__c = 'Neurology';
        geoa4.Zip_from__c = 0;
        geoa4.Zip_to__c = 13000;
        geoa4.Country__c = 'US';
        Insert geoa4;
        
        //Insert GeoSpecialty
        Id trecIdA5 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa5 = new Geo_Specialty_Terr__c();
        geoa5.RecordTypeId = trecIdA5;
        geoa5.Name = 'Pediatrics_geo_speciality_terr1';
        geoa5.Specialty__c = 'Pediatrics';
        geoa5.Terr_Name__c = 'Pediatrics_geo_speciality_terr';
        geoa5.Zip__c = '13434';
        geoa5.Country__c = 'US';
        Insert geoa5;
        
        //Insert GeoSpecialty
        Id trecIdA6 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa6 = new Geo_Specialty_Terr__c();
        geoa6.RecordTypeId = trecIdA6;
        geoa6.Name = 'NewYork';
        geoa6.Specialty__c = 'Cardiology';
        geoa6.Terr_Name__c = 'NewYork';
        geoa6.Zip__c = '12345,13434';
        geoa6.Country__c = 'US';
        Insert geoa6;
        
        //Insert GeoSpecialty
        Id trecIdA7 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa7 = new Geo_Specialty_Terr__c();
        geoa7.RecordTypeId = trecIdA7;
        geoa7.Name = 'East_Derm';
        geoa7.Specialty__c = 'Cardiology';
        geoa7.Terr_Name__c = 'East_Derm';
        geoa7.Zip_from__c = 0;
        geoa7.Zip_to__c = 16000;
        geoa7.Country__c = 'US';
        Insert geoa7;
        
        string selectedCountry = 'US';
        
        ATAGeneratorNew ATLM = new ATAGeneratorNew();
        ATLM.previewATL = false;
        ATLM.geoSpeciality();
        string ATLQueryA = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_ID__c = :accIdA';
        Account_Territory_Alignment__c atlA = Database.query(ATLQueryA);
        system.debug(atlA);
        system.assertEquals(';North_Cardio;East_Derm;East_onco;NewYork;', atlA.Territory_List__c);
        string ATLQueryA1 = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_ID__c = :accIdA2';
        Account_Territory_Alignment__c atlA1 = Database.query(ATLQueryA1);
        system.debug(atlA1);
        system.assertEquals(';Pediatrics_geo_speciality_terr;', atlA1.Territory_List__c);
        
        
        //Insert Account
        Id accrecIdA1 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdA1);
        Account accA1 = new Account();
        accA1.RecordtypeId = accrecIdA1;
        accA1.Name = 'Test 0A';
        accA1.Category__c = 'A';
        accA1.Specialty__c = 'Cardiology';
        Insert accA1;
        string accIdA1 = accA1.Id;
        
        
        //Insert Address
        Schema.Address addA2 = new Schema.Address();
        addA2.Account__c = accA1.Id;
        addA2.Street = 'Hyderabad';
        addA2.ZipCode__c = '07860';
        Insert addA2;
        
        ATLM.previewATL = false;
        ATLM.geoSpeciality();
        
       /* //Update Account address as Inactive and execute Realign
        Schema.Address updAddr = [Select id,name,Account__c,inactive_vod__c from Schema.Address where id = :addA2.id];
        updAddr.inactive_vod__c= true;
        update updAddr;
         */
        ATLM.RealignTerritory();
    }
    
    //EmailNotification
    @isTest static void sendNotificationOnJobExecutionTest(){  
        //Insert Contact
        contact Con = new contact();
        Con.LastName = 'Suchitra';
        Con.Email = 'snagaraju@framesol.com';
        insert Con;
        Id ContId = Con.Id;
        
        EmailTemplate emailTemplate = [Select Id,Subject,Description,HtmlValue,DeveloperName,Body from EmailTemplate where name = 'ATL Job: ATL Job Execution Results'];
        Id EmailId =  emailTemplate.id;
        
        
        //Fetch Job Id
        ATL_Job_Detail__c SubmittedJob = new ATL_Job_Detail__c(Job_Category__c ='All',Status__c='In Progress',Country__c ='US',Product_Metrics_Check__c ='None');
        insert SubmittedJob;
        Id JobId = SubmittedJob.id;
        Test.startTest();
        ATAGeneratorNew.sendNotificationOnJobExecution(JobId, ContId, EmailId); 
        // we assert buy what governor limits say 
        Integer invocations = Limits.getEmailInvocations();
        Test.stopTest();
        System.assertEquals(1, invocations, 'Email has not been sent');
    }
    
    @isTest static void prepareTriggerTest(){
      /*  Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet); */
        
        //For Specialty Method
        //Insert Account
        Id accrecId = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecId);
        Account acc = new Account();
        acc.RecordtypeId = accrecId;
        acc.Name = 'Test 0135';
        acc.Category__c = 'B';
        acc.Rule_Territory_List__c = 'Dermatology;Oncology;';
        acc.Specialty__c = 'Oncology';
        acc.Territory_Processed__c = false;
        Insert acc;
        string accId = acc.Id;
        
        //Insert Address
        Schema.Address add = new Schema.Address();
        add.Account__c = acc.Id;
        add.Street = 'Hyderabad';
        add.ZipCode__c = 'ABCD';
        Insert add;
        
        //Insert ATL
        Account_Territory_Alignment__c atlI = new Account_Territory_Alignment__c();
        atlI.External_ID__c = acc.Id;
        Insert atlI;
        
        
        //Insert speciality
        Id trecId = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geos = new Geo_Specialty_Terr__c();
        geos.RecordTypeId = trecId;
        geos.Name = 'Cardiology_Speciality';
        geos.Terr_Name__c = 'Cardiology';
        geos.Specialty__c = 'Cardiology';
        geos.Country__c = 'US';
        Insert geos;
        
        //Insert speciality
        Id trecId1 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geos1 = new Geo_Specialty_Terr__c();
        geos1.RecordTypeId = trecId1;
        geos1.Name = 'Dermatology';
        geos1.Terr_Name__c = 'Dermatology';
        geos1.Specialty__c = 'Oncology';
        geos1.Country__c = 'US';
        Insert geos1;
        
        //Insert speciality
        Id trecId2 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geos2 = new Geo_Specialty_Terr__c();
        geos2.RecordTypeId = trecId2;
        geos2.Name = 'Dermatology_2';
        geos2.Terr_Name__c = 'Oncology';
        geos2.Specialty__c = 'Oncology';
        geos2.Country__c = 'US';
        Insert geos2;
        
        ATAGeneratorNew ATLM = new ATAGeneratorNew();
        ATLM.previewATL = false; 
        ATLM.Jobaccess();
        ATLM.sendEmail = false;
        ATLM.selectedCategory = 'B';
        ATLM.prepareTrigger();
        string ATLQuery = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_ID__c = :accId';
        Account_Territory_Alignment__c atl = Database.query(ATLQuery);
        system.debug(atl.Territory_List__c);
        system.assertEquals(';Dermatology;Oncology;', atl.Territory_List__c); 
        
        // For Geo Method
        //Insert Account
        Id accrecIdC = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdC);
        Account accC = new Account();
        accC.RecordtypeId = accrecIdC;
        accC.Name = 'Test 0C';
        accC.Category__c = 'C';
        accC.Rule_Territory_List__c = 'Oncology;East_Neuro;';
        accC.Specialty__c = 'Cardiology';
        Insert accC;
        string accIdC = accC.Id;
        
        //Insert Address
        Schema.Address addC = new Schema.Address();
        addC.Account__c = accC.Id;
        addC.Street = 'Hyderabad';
        addC.ZipCode__c = '7860';
        Insert addC;
        
        //Insert Address
        Schema.Address addC1 = new Schema.Address();
        addC1.Account__c = accC.Id;
        addC1.Street = 'Hyderabad';
        addC1.ZipCode__c = '11100';
        Insert addC1;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIC = new Account_Territory_Alignment__c();
        atlIC.External_ID__c = accC.Id;
        Insert atlIC;
        
        //Insert Geo
        Id trecIdC = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo').getRecordTypeId();
        Geo_Specialty_Terr__c geoc = new Geo_Specialty_Terr__c();
        geoc.RecordTypeId = trecIdC;
        geoc.Name = 'Oncology_geo';
        geoc.Terr_Name__c = 'Oncology';
        geoc.Zip__c = '07860';
        geoc.Country__c = 'US';
        Insert geoc;
        
        //Insert Geo
        Id trecIdC1 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo').getRecordTypeId();
        Geo_Specialty_Terr__c geoc1 = new Geo_Specialty_Terr__c();
        geoc1.RecordTypeId = trecIdC1;
        geoc1.Name = '111000_geo';
        geoc1.Terr_Name__c = 'East_Neuro';
        geoc1.Zip__c = '11100';
        geoc1.Country__c = 'US';
        Insert geoc1;
        
        ATAGeneratorNew ATLM1 = new ATAGeneratorNew();
        ATLM1.previewATL = false;
        ATLM1.Jobaccess();
        ATLM1.sendEmail = false;
        ATLM1.selectedCategory = 'C';
        ATLM1.prepareTrigger();
        string ATLQueryC = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_ID__c = :accIdC';
        Account_Territory_Alignment__c atlC = Database.query(ATLQueryC);
        system.debug(atlC);
        system.assertEquals(';Oncology;East_Neuro;', atlC.Territory_List__c);
        
        // For GeoSpeciality Method
        //Insert Account
        Id accrecIdA = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdA);
        Account accA = new Account();
        accA.RecordtypeId = accrecIdA;
        accA.Name = 'Test 0A';
        accA.Rule_Territory_List__c = 'North_Cardio;East_Derm;East_onco;NewYork;';
        accA.Category__c = 'A';
        accA.Specialty__c = 'Cardiology';
        Insert accA;
        string accIdA = accA.Id;
        
        //Insert Account
        Id accrecIdA2 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdA2);
        Account accA2 = new Account();
        accA2.RecordtypeId = accrecIdA;
        accA2.Name = 'Test 0A1';
        accA2.Rule_Territory_List__c = 'Pediatrics_geo_speciality_terr;';
        accA2.Category__c = 'A';
        accA2.Specialty__c = 'Pediatrics';
        Insert accA2;
        string accIdA2 = accA2.Id;
        
        
        //Insert Address
        Schema.Address addA = new Schema.Address();
        addA.Account__c = accA.Id;
        addA.Street = 'Hyderabad';
        addA.ZipCode__c = '07860';
        Insert addA;
        
        //Insert Address
        Schema.Address addA1 = new Schema.Address();
        addA1.Account__c = accA.Id;
        addA1.Street = 'Hyderabad';
        addA1.ZipCode__c = '44455';
        Insert addA1;
        
        //Insert Address
        Schema.Address addA3 = new Schema.Address();
        addA3.Account__c = accA2.Id;
        addA3.Street = 'Hyderabad';
        addA3.ZipCode__c = '13434';
        Insert addA3;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIA = new Account_Territory_Alignment__c();
        atlIA.External_ID__c = accA.Id;
        Insert atlIA;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIA2 = new Account_Territory_Alignment__c();
        atlIA2.External_ID__c = accA2.Id;
        Insert atlIA2;
        
        //Insert GeoSpecialty
        Id trecIdA = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa = new Geo_Specialty_Terr__c();
        geoa.RecordTypeId = trecIdA;
        geoa.Name = 'East_onco Geo';
        geoa.Specialty__c = 'Cardiology';
        geoa.Terr_Name__c = 'East_onco';
        geoa.Zip__c = '07860';
        geoa.Country__c = 'US';
        Insert geoa;
        
        //Insert GeoSpecialty
        Id trecIdA2 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa2 = new Geo_Specialty_Terr__c();
        geoa2.RecordTypeId = trecIdA2;
        geoa2.Name = 'North_Cardio';
        geoa2.Specialty__c = 'Cardiology';
        geoa2.Terr_Name__c = 'North_Cardio';
        geoa2.Zip_from__c = 0;
        geoa2.Zip_to__c = 46750;
        geoa2.Country__c = 'US';
        Insert geoa2;
        
        //Insert GeoSpecialty
        Id trecIdA1 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa1 = new Geo_Specialty_Terr__c();
        geoa1.RecordTypeId = trecIdA1;
        geoa1.Name = 'NewYork';
        geoa1.Specialty__c = 'Cardiology';
        geoa1.Terr_Name__c = 'NewYork';
        geoa1.Zip__c = '44455';
        geoa1.Country__c = 'US';
        Insert geoa1;
        
        //Insert GeoSpecialty
        Id trecIdA3 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa3 = new Geo_Specialty_Terr__c();
        geoa3.RecordTypeId = trecIdA3;
        geoa3.Name = 'Pediatrics_geo_speciality_terr';
        geoa3.Specialty__c = 'Pediatrics';
        geoa3.Terr_Name__c = 'Pediatrics_geo_speciality_terr';
        geoa3.Zip__c = '13433,12345';
        geoa3.Country__c = 'US';
        Insert geoa3;
        
        //Insert GeoSpecialty
        Id trecIdA4 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa4 = new Geo_Specialty_Terr__c();
        geoa4.RecordTypeId = trecIdA4;
        geoa4.Name = 'Neurology';
        geoa4.Specialty__c = 'Pediatrics';
        geoa4.Terr_Name__c = 'Neurology';
        geoa4.Zip_from__c = 0;
        geoa4.Zip_to__c = 13000;
        geoa4.Country__c = 'US';
        Insert geoa4;
        
        //Insert GeoSpecialty
        Id trecIdA5 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa5 = new Geo_Specialty_Terr__c();
        geoa5.RecordTypeId = trecIdA5;
        geoa5.Name = 'Pediatrics_geo_speciality_terr1';
        geoa5.Specialty__c = 'Pediatrics';
        geoa5.Terr_Name__c = 'Pediatrics_geo_speciality_terr';
        geoa5.Zip__c = '13434';
        geoa5.Country__c = 'US';
        Insert geoa5;
        
        //Insert GeoSpecialty
        Id trecIdA6 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa6 = new Geo_Specialty_Terr__c();
        geoa6.RecordTypeId = trecIdA6;
        geoa6.Name = 'NewYork';
        geoa6.Specialty__c = 'Cardiology';
        geoa6.Terr_Name__c = 'NewYork';
        geoa6.Zip__c = '12345,13434';
        geoa6.Country__c = 'US';
        Insert geoa6;
        
        //Insert GeoSpecialty
        Id trecIdA7 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geoa7 = new Geo_Specialty_Terr__c();
        geoa7.RecordTypeId = trecIdA7;
        geoa7.Name = 'East_Derm';
        geoa7.Specialty__c = 'Cardiology';
        geoa7.Terr_Name__c = 'East_Derm';
        geoa7.Zip_from__c = 0;
        geoa7.Zip_to__c = 16000;
        geoa7.Country__c = 'US';
        Insert geoa7;
        
        string selectedCountry = 'US';
        
        ATAGeneratorNew ATLM2 = new ATAGeneratorNew();
        ATLM2.previewATL = false;
        ATLM2.Jobaccess();
        ATLM2.sendEmail = false;
        ATLM2.selectedCategory = 'A';
        ATLM2.prepareTrigger();
        string ATLQueryA = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_ID__c = :accIdA';
        Account_Territory_Alignment__c atlA = Database.query(ATLQueryA);
        system.debug(atlA);
        system.assertEquals(';North_Cardio;East_Derm;East_onco;NewYork;', atlA.Territory_List__c);
        string ATLQueryA1 = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_ID__c = :accIdA2';
        Account_Territory_Alignment__c atlA1 = Database.query(ATLQueryA1);
        system.debug(atlA1);
        system.assertEquals(';Pediatrics_geo_speciality_terr;', atlA1.Territory_List__c);
        
        ATAGeneratorNew ATLM3 = new ATAGeneratorNew();
        ATLM3.previewATL = false;
        ATLM3.Jobaccess();
        ATLM3.sendEmail = false;
        ATLM3.selectedCategory = 'All';
        ATLM3.prepareTrigger(); 
        
        
    }
    
    // Test method to cover the logic in ruleAccess() method
    @isTest static void testRuleAccess() {
      /*  Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet); */
        
        // Test data setup: Create test records needed for testing
        Rule__c testRule = new Rule__c(
            Name = 'Test Rule',
            Status__c = 'Active',
            Rule_Type__c = 'Base', // or 'Hierarchy'
            Account_Filter_Logic__c = 'Account_vod__r.Specialty__c = \'Cardiology\'',
            Address_Filter_Logic__c = 'ZipCode__c = \'7860\'',
            TerritoryList__c = 'California;West_Derm', // Example territory list
            Account_Category__c = 'A', // Example category
            Start_Date__c = Date.today().addDays(-1), // Example start date
            End_Date__c = Date.today().addDays(1) // Example end date
        );
        insert testRule;
        
        Rule__c testRule2 = new Rule__c(
            Name = 'Test Rule',
            Status__c = 'Active',
            Rule_Type__c = 'Base', // or 'Hierarchy'
            Account_Filter_Logic__c = 'Account_vod__r.Specialty__c = \'Cardiology\'',
            Address_Filter_Logic__c = 'ZipCode__c = \'7860\'',
            TerritoryList__c = 'East_Derm', // Example territory list
            Account_Category__c = 'A', // Example category
            Start_Date__c = Date.today().addDays(-1), // Example start date
            End_Date__c = Date.today().addDays(1) // Example end date
        );
        insert testRule2;
        
        //Insert Account
        Id accrecIdC = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdC);
        Account accC = new Account();
        accC.RecordtypeId = accrecIdC;
        accC.Name = 'Test 0C';
        accC.Specialty__c = 'Cardiology';
        Insert accC;
        string accIdC = accC.Id;
        
        //Insert Address
        Schema.Address addC = new Schema.Address();
        addC.Account__c = accC.Id;
        addC.Street = 'Hyderabad';
        addC.ZipCode__c = '7860';
        Insert addC;
        
        //Hirearchy
        // Test data setup: Create test records needed for testing
        Rule__c testRule1 = new Rule__c(
            Name = 'Test Rule',
            Status__c = 'Active',
            Rule_Type__c = 'Hierarchy', // or 'Hierarchy'
            Account_Filter_Logic__c = 'Specialty__c = \'Cardiology\'', // Example filter logic
            TerritoryList__c = 'California;West_Derm', // Example territory list
            Account_Hierarchy_Rule__c = 'Assign_HCO', // Example category
            Start_Date__c = Date.today().addDays(-1), // Example start date
            End_Date__c = Date.today().addDays(1) // Example end date
        );
        insert testRule1;
        
        Rule__c testRule3 = new Rule__c(
            Name = 'Test Rule',
            Status__c = 'Active',
            Rule_Type__c = 'Hierarchy', // or 'Hierarchy'
            Account_Filter_Logic__c = 'Specialty__c = \'Cardiology\'', // Example filter logic
            TerritoryList__c = 'East_Derm', // Example territory list
            Account_Hierarchy_Rule__c = 'Assign_HCO', // Example category
            Start_Date__c = Date.today().addDays(-1), // Example start date
            End_Date__c = Date.today().addDays(1) // Example end date
        );
        insert testRule3;
        
        //Insert Account
        Id accrecIdC1 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdC1);
        Account accC1 = new Account();
        accC1.RecordtypeId = accrecIdC;
        accC1.Name = 'Test 0C';
        accC1.Specialty__c = 'Cardiology';
        Insert accC1;
        string accIdC1 = accC1.Id;
        
        //Insert Address
        Schema.Address addC1 = new Schema.Address();
        addC1.Account__c = accC1.Id;
        addC1.Street = 'Hyderabad';
        addC1.ZipCode__c = '7860';
        Insert addC1;
        
        // Call the ruleAccess() method
        Test.startTest();
        ATAGeneratorNew ATLM = new ATAGeneratorNew();
        ATLM.ruleAccess();
        Test.stopTest();
        
        // Assert the expected outcomes or changes in the database
        // Write assertions to verify that the accounts were updated as expected
        // For example:
        Account updatedAccount = [SELECT Id, Category__c, Rule_Territory_List__c FROM Account WHERE Id = :accIdC];
        System.assertEquals('A', updatedAccount.Category__c);
        System.assertEquals('California;West_Derm;East_Derm;', updatedAccount.Rule_Territory_List__c);
        Account updatedAccount1 = [SELECT Id, Hierarchy__c, Rule_Hierarchy_Territory_List__c FROM Account WHERE Id = :accIdC1];
        System.assertEquals('Assign_HCO', updatedAccount1.Hierarchy__c);
        System.assertEquals('California;West_Derm;East_Derm;', updatedAccount1.Rule_Hierarchy_Territory_List__c);
    }
    
    /*
    @isTest static void ParentTest(){
    /*    Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet);
        
		 
        // For Parent Method
        //Insert Parent Account
        Id accrecIdA = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Hospital').getRecordTypeId();
        system.debug(accrecIdA);
        Account accA = new Account();
        accA.RecordtypeId = accrecIdA;
        accA.Name = 'Test 0A';
        accA.Category__c = 'A';
        accA.Specialty__c = 'Cardiology';
        Insert accA;
        string accIdA = accA.Id;
        
        //Insert Address
        Schema.Address addD1 = new Schema.Address();
        addD1.Account__c = accA.Id;
        addD1.Street = 'Hyderabad';
        addD1.ZipCode__c = '44455';
        Insert addD1;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIA = new Account_Territory_Alignment__c();
        atlIA.External_ID__c = accA.Id;
        atlIA.Account__c = accA.Id;
        atlIA.Territory_List__c = ';NewYork;Oncology;';
        Insert atlIA;
        
        //Insert child Account
        Id accrecIdA1 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdA1);
        Account accD = new Account();
        accD.RecordtypeId = accrecIdA1;
        accD.Name = 'Test 0D';
        accD.Hierarchy__c = 'Assign_HCP';
        accD.Rule_Hierarchy_Territory_List__c = 'NewYork;';
        accD.Specialty__c = 'Cardiology';
        accD.ParentId = accA.Id;
        Insert accD;
        Id accIdD = accD.Id;
        
        Account accD1 = new Account();
        accD1.RecordtypeId = accrecIdA1;
        accD1.Name = 'Test 0D1';
        accD1.Hierarchy__c = 'Assign_HCP';
        accD1.Specialty__c = 'Cardiology';
        accD1.Rule_Hierarchy_Territory_List__c = 'NewYork;';
        accD1.ParentId = accA.Id;
        Insert accD1;
        Id accIdD1 = accD1.Id;
        
        //Insert ATL
        Account_Territory_Alignment__c atlID = new Account_Territory_Alignment__c();
        atlID.External_ID__c = accD.Id;
        Insert atlID;
        
        Account_Territory_Alignment__c atlID1 = new Account_Territory_Alignment__c();
        atlID1.External_ID__c = accD1.Id;
        Insert atlID1;
        
        //Insert Child Account Relationship
        Child_Account__c ChldAcc = new Child_Account__c();
        ChldAcc.Child_Account__c = accIdD;
        ChldAcc.parent_Account__c = accIdA;
        Insert ChldAcc;
        
        Child_Account__c ChldAcc1 = new Child_Account__c();
        ChldAcc1.Child_Account__c = accIdD1;
        ChldAcc1.parent_Account__c = accIdA;
        Insert ChldAcc1;
        
        List<Account_Territory_Alignment__c> parentATL = [SELECT Account__c,Territory_List__c,Territory_To_Add__c FROM Account_Territory_Alignment__c where account__c in (SELECT Parent_Account__c FROM Child_Account__c where Child_Account_vod__r.Hierarchy__c = 'Assign_HCP')];
        system.debug(parentATL);
        
        List<account> accountCatD = [SELECT id,Name,Rule_Hierarchy_Territory_List__c from account where id in (SELECT Child_Account__c FROM Child_Account__c where Child_Account_vod__r.Hierarchy__c = 'Assign_HCP' and Child_Account_vod__r.Hierarchy_Processed__c = false)];
        system.debug(accountCatD);
        
        ATAGeneratorNew ATLM = new ATAGeneratorNew();
        ATLM.previewATL = false;
        ATLM.parent();
        string ATLQueryA = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_ID__c = :accIdD';
        Account_Territory_Alignment__c atlA = Database.query(ATLQueryA);
        system.debug(atlA);
        system.assertEquals(';NewYork;', atlA.Territory_List__c);
    }
    */
    
    /*
    @isTest static void childTest(){
       /* Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet); 
        
        // For Parent Method
        //Insert Parent Account
        Id accrecIdA = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Hospital').getRecordTypeId();
        system.debug(accrecIdA);
        Account accA = new Account();
        accA.RecordtypeId = accrecIdA;
        accA.Name = 'Test 0A';
        accA.Hierarchy__c = 'Assign_HCO';
        accA.Rule_Hierarchy_Territory_List__c = 'NewYork;';
        accA.Specialty__c = 'Cardiology';
        Insert accA;
        string accIdA = accA.Id;
        
        //Insert Address
        Schema.Address addD1 = new Schema.Address();
        addD1.Account__c = accA.Id;
        addD1.Street = 'Hyderabad';
        addD1.ZipCode__c = '44455';
        Insert addD1;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIA = new Account_Territory_Alignment__c();
        atlIA.External_ID__c = accA.Id;
        Insert atlIA;
        
        //Insert child Account
        Id accrecIdA1 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdA1);
        Account accD = new Account();
        accD.RecordtypeId = accrecIdA1;
        accD.Name = 'Test 0D';
        accD.Specialty__c = 'Cardiology';
        accD.ParentId = accA.Id;
        Insert accD;
        Id accIdD = accD.Id;
        
        //Insert ATL
        Account_Territory_Alignment__c atlID = new Account_Territory_Alignment__c();
        atlID.External_ID__c = accD.Id;
        atlID.Account__c = accD.Id;
        atlID.Territory_List__c = ';NewYork;Oncology;';
        Insert atlID;
        
        //Insert Child Account Relationship
        Child_Account__c ChldAcc = new Child_Account__c();
        ChldAcc.Child_Account__c = accIdD;
        ChldAcc.parent_Account__c = accIdA;
        Insert ChldAcc;
        
        
        ATAGeneratorNew ATLM = new ATAGeneratorNew();
        ATLM.previewATL = false;
        ATLM.child();
        string ATLQueryA = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_ID__c = :accIdA';
        Account_Territory_Alignment__c atlA = Database.query(ATLQueryA);
        system.debug(atlA);
        system.assertEquals(';NewYork;', atlA.Territory_List__c);
        
        // For Parent Method
        //Insert Parent Account
        Id accrecIdA111 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Hospital').getRecordTypeId();
        Account accA1 = new Account();
        accA1.RecordtypeId = accrecIdA111;
        accA1.Name = 'Test 0A';
        accA1.Hierarchy__c = 'Assign_HCO';
        accA1.Specialty__c = 'Cardiology';
        Insert accA1;
        string accIdA1 = accA1.Id;
        
        //Insert Address
        Schema.Address addD11 = new Schema.Address();
        addD11.Account__c = accA1.Id;
        addD11.Street = 'Hyderabad';
        addD11.ZipCode__c = '44455';
        Insert addD11;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIA1 = new Account_Territory_Alignment__c();
        atlIA1.External_ID__c = accA1.Id;
        Insert atlIA1;
        
        //Insert child Account
        Id accrecIdA11 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        Account accD1 = new Account();
        accD1.RecordtypeId = accrecIdA11;
        accD1.Name = 'Test 0D';
        accD1.Specialty__c = 'Cardiology';
        accD1.ParentId = accA1.Id;
        Insert accD1;
        Id accIdD1 = accD1.Id;
        
        //Insert ATL
        Account_Territory_Alignment__c atlID1 = new Account_Territory_Alignment__c();
        atlID1.External_ID__c = accD1.Id;
        atlID1.Account__c = accD1.Id;
        atlID1.Territory_List__c = ';NewYork;Oncology;';
        Insert atlID1;
        
        //Insert Child Account Relationship
        Child_Account__c ChldAcc1 = new Child_Account__c();
        ChldAcc1.Child_Account__c = accIdD1;
        ChldAcc1.parent_Account__c = accIdA1;
        Insert ChldAcc1;
        
        
        ATAGeneratorNew ATLM1 = new ATAGeneratorNew();
        ATLM1.previewATL = false;
        ATLM1.child();
        string ATLQueryA1 = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_ID__c = :accIdA1';
        Account_Territory_Alignment__c atlA1 = Database.query(ATLQueryA1);
        system.debug(atlA1);
        system.assertEquals(Null, atlA1.Territory_List__c);
    }
    */
    
}