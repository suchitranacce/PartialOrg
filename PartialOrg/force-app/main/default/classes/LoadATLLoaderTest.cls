@isTest
public class LoadATLLoaderTest {
        @isTest static void specialityTest(){
       /* Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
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
        //acc.External_ID_vod__c = '30000156';
        //acc.Do_Not_Create_Child_Account_vod__c = true;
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
        string ATLQuery = 'select Name,Territory_vod__c From Account_Territory_Alignment__c where External_ID__c = :accId';
        Account_Territory_Alignment__c atl = Database.query(ATLQuery);
        system.debug(atl);
        system.assertEquals(';Dermatology;Oncology;', atl.Territory_list__c);
        
        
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
        }

}