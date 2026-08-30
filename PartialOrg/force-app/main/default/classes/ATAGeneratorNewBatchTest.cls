@isTest
public class ATAGeneratorNewBatchTest {
    
    @isTest static void BatchTest(){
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
        acc.Specialty__c = 'Oncology';
        acc.Rule_Territory_List__c = 'Dermatology;Oncology;';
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
        atlI.External_Id__c = acc.Id;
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
        geos1.Specialty__c = 'Dermatology';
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
        addC.ZipCode__c = 'ABCDE';
        Insert addC;
        
        //Insert Address
        Schema.Address addC1 = new Schema.Address();
        addC1.Account__c = accC.Id;
        addC1.Street = 'Hyderabad';
        addC1.ZipCode__c = '111000';
        Insert addC1;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIC = new Account_Territory_Alignment__c();
        atlIC.External_Id__c = accC.Id;
        Insert atlIC;
        
        //Insert Geo
        Id trecIdC = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo').getRecordTypeId();
        Geo_Specialty_Terr__c geoc = new Geo_Specialty_Terr__c();
        geoc.RecordTypeId = trecIdC;
        geoc.Name = 'Oncology_geo';
        geoc.Terr_Name__c = 'Oncology';
        geoc.Zip__c = 'ABCDE';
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
        
       /* 
        
        // For GeoSpeciality Method
        //Insert Account
        Id accrecIdA = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdA);
        Account accA = new Account();
        accA.RecordtypeId = accrecIdA;
        accA.LastName = 'Test 0A';
        accA.Category__c = 'A';
        accA.Specialty_1_vod__c = 'Cardiology';
        accA.Rule_Territory_List__c = 'North_Cardio;East_Derm;East_onco;NewYork;';
        Insert accA;
        string accIdA = accA.Id;
        
        //Insert Account
        Id accrecIdA2 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdA2);
        Account accA2 = new Account();
        accA2.RecordtypeId = accrecIdA2;
        accA2.LastName = 'Test 0A1';
        accA2.Category__c = 'A';
        accA2.Specialty_1_vod__c = 'Pediatrics';
        accA2.Rule_Territory_List__c = 'Pediatrics_geo_speciality_terr;';
        Insert accA2;
        string accIdA2 = accA2.Id;
        
        
        //Insert Address
        Address_vod__c addA = new Address_vod__c();
        addA.Account_vod__c = accA.Id;
        addA.Name = 'Hyderabad';
        addA.Zip_vod__c = '07860';
        Insert addA;
        
        //Insert Address
        Address_vod__c addA1 = new Address_vod__c();
        addA1.Account_vod__c = accA.Id;
        addA1.Name = 'Hyderabad';
        addA1.Zip_vod__c = '444555';
        Insert addA1;
        
        //Insert Address
        Address_vod__c addA3 = new Address_vod__c();
        addA3.Account_vod__c = accA2.Id;
        addA3.Name = 'Hyderabad';
        addA3.Zip_vod__c = '13434';
        Insert addA3;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIA = new Account_Territory_Alignment__c();
        atlIA.External_Id__c = accA.Id;
        Insert atlIA;
        
        //Insert ATL
        Account_Territory_Alignment__c atlIA2 = new Account_Territory_Alignment__c();
        atlIA2.External_Id__c = accA2.Id;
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
        geoa1.Zip__c = '444555';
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
       */ 
        Test.startTest();
        ATAGeneratorNewBatch ba= new ATAGeneratorNewBatch();
        Id jobid= Database.executeBatch(ba,5);
        Test.stopTest();
        
        
        string ATLQuery = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_Id__c = :accId';
        Account_Territory_Alignment__c atl = Database.query(ATLQuery);
        system.debug(atl);
        //system.assertEquals(';Dermatology;Oncology;', atl.Territory_List__c);
 		//Assert.isNotNull(atl.Territory_List__c);
        
        string ATLQueryC = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_Id__c = :accIdC';
        Account_Territory_Alignment__c atlC = Database.query(ATLQueryC);
        system.debug(atlC);
        Assert.isNotNull(atlC.Territory_List__c);
        
        /*
        string ATLQueryA = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_Id__c = :accIdA';
        Account_Territory_Alignment__c atlA = Database.query(ATLQueryA);
        system.debug(atlA);
        system.assertEquals(';North_Cardio;East_Derm;East_onco;NewYork;', atlA.Territory_List__c);
        
        string ATLQueryA1 = 'select Name,Territory_List__c From Account_Territory_Alignment__c where External_Id__c = :accIdA2';
        Account_Territory_Alignment__c atlA1 = Database.query(ATLQueryA1);
        system.debug(atlA1);
        system.assertEquals(';Pediatrics_geo_speciality_terr;', atlA1.Territory_List__c);
*/
    }

}