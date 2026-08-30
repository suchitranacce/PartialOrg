@isTest
public class LoadATLTest {

    @isTest static void LoadATLMetTest(){
     /*   Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet);  */
        
        // For Geo Method
        //Insert Account
        Id accrecIdC = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdC);
        Account accC = new Account();
        accC.RecordtypeId = accrecIdC;
        accC.Name = 'Test 0C';
        accC.Category__c = 'C';
        accC.Specialty__c = 'Cardiology';
        Insert accC;
        string accIdC = accC.Id;
        
        //Insert Address
        Schema.Address addC = new  Schema.Address();
        addC.Account__c = accC.Id;
        addC.Street = 'Hyderabad';
        addC.ZipCode__c = 'ABCD';
        Insert addC;
        
        //Insert Address
         Schema.Address addC1 = new  Schema.Address();
        addC1.Account__c = accC.Id;
        addC1.Street = 'Hyderabad';
        addC1.ZipCode__c = '111000';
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
        geoc.Zip__c = 'ABCD';
        geoc.Country__c = 'US';
        Insert geoc;
        
        //Insert Geo
        Id trecIdC1 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo').getRecordTypeId();
        Geo_Specialty_Terr__c geoc1 = new Geo_Specialty_Terr__c();
        geoc1.RecordTypeId = trecIdC1;
        geoc1.Name = '111000_geo';
        geoc1.Terr_Name__c = 'East_Neuro';
        geoc1.Zip__c = '111000';
        geoc1.Country__c = 'US';
        Insert geoc1;
        
        ATAGeneratorNew ATLM = new ATAGeneratorNew();
        ATLM.previewATL = false;
        ATLM.Geo();
        string ATLQueryC = 'select Name,Territory_vod__c From Account_Territory_Alignment__c where External_ID__c = :accIdC';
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
    }
}