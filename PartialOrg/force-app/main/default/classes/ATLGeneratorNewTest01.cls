@isTest
public class ATLGeneratorNewTest01 {
    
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
        acc.Specialty__c = 'Cardiology';
        Insert acc;
        string accId = acc.Id;
        
        //Insert Address
        Schema.Address add = new Schema.Address();
        add.Account__c = acc.Id;
        add.Street = 'Hyderabad';
        add.ZipCode__c = 'ABCD';
        Insert add;
        
        //Insert ATL
        Account_Territory_Loader_vod__c atlI = new Account_Territory_Loader_vod__c();
        atlI.External_ID_vod__c = acc.Id;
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
        
        ATLGeneratorNew ATLM = new ATLGeneratorNew();
        ATLM.previewATL = false;
        ATLM.selectedCategory = 'B';
        ATLM.prepareTrigger();
        string ATLQuery = 'select Name,Territory_vod__c From Account_Territory_Loader_vod__c where External_ID_vod__c = :accId';
        Account_Territory_Loader_vod__c atl = Database.query(ATLQuery);
        system.debug(atl);
        system.assertEquals(';Cardiology;', atl.Territory_vod__c);
        
        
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
        
        ATLM.previewATL = True; 
        ATLM.selectedCategory = 'B';
        ATLM.prepareTrigger();       
        
        string ATLQueryC1 = 'select id,Territory_To_Add__c From Account_Territory_Preview__c where Account__c = :accId1';
        Account_Territory_Preview__c atlC1 = Database.query(ATLQueryC1);
        system.debug(atlC1);
        system.assertEquals(';Dermatology;Oncology;', atlC1.Territory_To_Add__c);
        
        /*
        //ProdMetrics Check 
        
//ProdMetric & Territory Creation
        
         //Insert Product
        product_vod__c NProd = new product_vod__c();
        NProd.name = 'Test Prod';
        insert NProd;
        
  		//Insert Prod Metr
        Product_Metrics_vod__c ProdMtr = new Product_Metrics_vod__c();
        ProdMtr.Account__c = accId;
        ProdMtr.Products_vod__c = NProd.Id;
        insert ProdMtr;            

        Id exuserid = UserInfo.getUserId();
        
        
        My_Setup_Products_vod__c MProdSetup = new My_Setup_Products_vod__c();
        MProdSetup.Product_vod__c = NProd.Id;
        MProdSetup.Ownerid = exuserid;
        insert MProdSetup;
        
        Territory2Model TstMdl = new Territory2Model();
		TstMdl.Name = 'Test Terr';
		insert TstMdl;
		
				
		List<sObject> listTerritoryType = Test.loadData(Territory2Type.sObjectType, 'TerritoryType');
		
		Territory2 NewTer = new Territory2();
		NewTer.Name = 'New Cardiology';
		NewTer.Territory2ModelId = TstMdl.id;
		NewTer.Territory2TypeId = listTerritoryType[0].id;
		insert NewTer;
        
        UserTerritory2Association UsrTer = new UserTerritory2Association();
		UsrTer.UserId = exuserid;
		UsrTer.Territory2id = NewTer.id;
		insert UsrTer;  
        
             
        list<id> ActId = new list<id>();
        ActId.add(accId);
        ActId.add(accId1);
        Map<Id, String> ProdMetrlist = ATLGeneratorNew.ProdMetricsResult(ActId);*/
    }
    
    @isTest static void GeoTest(){
      /*  Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet); */
        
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
        Schema.Address addC = new Schema.Address();
        addC.Account__c = accC.Id;
        addC.Street = 'Hyderabad';
        addC.ZipCode__c = 'ABCD';
        Insert addC;
        
        //Insert Address
        Schema.Address addC1 = new Schema.Address();
        addC1.Account__c = accC.Id;
        addC1.Street = 'Hyderabad';
        addC1.ZipCode__c = '111000';
        Insert addC1;
        
        //Insert ATL
        Account_Territory_Loader_vod__c atlIC = new Account_Territory_Loader_vod__c();
        atlIC.External_ID_vod__c = accC.Id;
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
        
        ATLGeneratorNew ATLM = new ATLGeneratorNew();
        ATLM.previewATL = false;
        ATLM.selectedCategory = 'C';
        ATLM.prepareTrigger();
        string ATLQueryC = 'select Name,Territory_vod__c From Account_Territory_Loader_vod__c where External_ID_vod__c = :accIdC';
        Account_Territory_Loader_vod__c atlC = Database.query(ATLQueryC);
        system.debug(atlC);
        system.assertEquals(';Oncology;East_Neuro;', atlC.Territory_vod__c);
        
        
        
        //Insert Account
        Id accrecIdC1 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdC1);
        Account accC1 = new Account();
        accC1.RecordtypeId = accrecIdC1;
        accC1.Name = 'Test 0C1';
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
        
        ATLM.previewATL = True;
        ATLM.selectedCategory = 'C';
        ATLM.prepareTrigger();
        
        string ATLQueryC1 = 'select Territory_To_Add__c From Account_Territory_Preview__c where Account__c = :accIdC1';
        List<Account_Territory_Preview__c> atlC1 = Database.query(ATLQueryC1);
        system.debug(atlC1);
        system.assertEquals(';Oncology;', atlC1[0].Territory_To_Add__c);
        
    }
    
    @isTest static void GeoSpecialtyTest(){
      /*  Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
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
        addA1.ZipCode__c = '444555';
        Insert addA1;
        
        //Insert Address
        Schema.Address addA3 = new Schema.Address();
        addA3.Account__c = accA2.Id;
        addA3.Street = 'Hyderabad';
        addA3.ZipCode__c = '13434';
        Insert addA3;
        
        //Insert ATL
        Account_Territory_Loader_vod__c atlIA = new Account_Territory_Loader_vod__c();
        atlIA.External_ID_vod__c = accA.Id;
        Insert atlIA;
        
        //Insert ATL
        Account_Territory_Loader_vod__c atlIA2 = new Account_Territory_Loader_vod__c();
        atlIA2.External_ID_vod__c = accA2.Id;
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
        
        string selectedCountry = 'US';
        
        ATLGeneratorNew ATLM = new ATLGeneratorNew();
        ATLM.previewATL = false;
        ATLM.selectedCategory = 'A';
        ATLM.prepareTrigger();
        string ATLQueryA = 'select Name,Territory_vod__c From Account_Territory_Loader_vod__c where External_ID_vod__c = :accIdA';
        Account_Territory_Loader_vod__c atlA = Database.query(ATLQueryA);
        system.debug(atlA);
        system.assertEquals(';North_Cardio;East_Derm;East_onco;NewYork;', atlA.Territory_vod__c);
        string ATLQueryA1 = 'select Name,Territory_vod__c From Account_Territory_Loader_vod__c where External_ID_vod__c = :accIdA2';
        Account_Territory_Loader_vod__c atlA1 = Database.query(ATLQueryA1);
        system.debug(atlA1);
        system.assertEquals(';Pediatrics_geo_speciality_terr;', atlA1.Territory_vod__c);
        
        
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
        
        ATLM.previewATL = True;
        ATLM.selectedCategory = 'A';
        ATLM.prepareTrigger();
        
        string ATLQueryC1 = 'select Territory_To_Add__c From Account_Territory_Preview__c where Account__c = :accIdA1';
        List<Account_Territory_Preview__c> atlC1 = Database.query(ATLQueryC1);
        system.debug(atlC1);
        system.assertEquals(';North_Cardio;East_Derm;East_onco;', atlC1[0].Territory_To_Add__c);
        
    }
    
    @isTest static void ParentTest(){
      /*  Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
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
        addD1.ZipCode__c = '444555';
        Insert addD1;
        
        //Insert ATL
        Account_Territory_Loader_vod__c atlIA = new Account_Territory_Loader_vod__c();
        atlIA.External_ID_vod__c = accA.Id;
        atlIA.Account_vod__c = accA.Id;
        atlIA.Territory_vod__c = ';NewYork;';
        Insert atlIA;
        
        //Insert child Account
        Id accrecIdA1 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdA1);
        Account accD = new Account();
        accD.RecordtypeId = accrecIdA1;
        accD.Name = 'Test 0D';
        accD.Category__c = 'D';
        accD.Specialty__c = 'Cardiology';
        accD.ParentId = accA.Id;
        Insert accD;
        Id accIdD = accD.Id;
        
        
        //Insert ATL
        Account_Territory_Loader_vod__c atlID = new Account_Territory_Loader_vod__c();
        atlID.External_ID_vod__c = accD.Id;
        atlID.Account_vod__c = accD.Id;
        Insert atlID;
        
        //Insert Child Account Relationship
        Child_Account__c ChldAcc = new Child_Account__c();
        ChldAcc.Child_Account__c = accIdD;
        ChldAcc.parent_Account__c = accIdA;
        Insert ChldAcc;
        
        List<Account_Territory_Loader_vod__c> parentATL = [SELECT Account__c,Territory_vod__c,Territory_To_Add_vod__c FROM Account_Territory_Loader_vod__c where Account__c in (SELECT Parent_Account__c FROM Child_Account__c where Child_Account_vod__r.category__c = 'D')];
        system.debug(parentATL);
        
        ATLGeneratorNew ATLM = new ATLGeneratorNew();
        ATLM.previewATL = false;
        ATLM.selectedCategory = 'D';
        ATLM.prepareTrigger();
        string ATLQueryA = 'select Name,Territory_vod__c From Account_Territory_Loader_vod__c where External_ID_vod__c = :accIdD';
        Account_Territory_Loader_vod__c atlA = Database.query(ATLQueryA);
        system.debug(atlA);
        system.assertEquals(';NewYork;', atlA.Territory_vod__c);
        
        
        Account accD1 = new Account();
        accD1.RecordtypeId = accrecIdA1;
        accD1.Name = 'Test 0D1';
        accD1.Category__c = 'D';
        accD1.Specialty__c = 'Cardiology';
        accD1.ParentId = accA.Id;
        Insert accD1;
        Id accIdD1 = accD1.Id;
        
        Child_Account__c ChldAcc1 = new Child_Account__c();
        ChldAcc1.Child_Account__c = accIdD1;
        ChldAcc1.parent_Account__c = accIdA;
        Insert ChldAcc1;
        
        ATLM.previewATL = True;
        ATLM.selectedCategory = 'D';
        ATLM.prepareTrigger();
        
        string ATLQueryC1 = 'select Territory_To_Add__c From Account_Territory_Preview__c where Account__c = :accIdD1';
        List<Account_Territory_Preview__c> atlC1 = Database.query(ATLQueryC1);
        system.debug(atlC1);
        system.assertEquals(';NewYork;', atlC1[0].Territory_To_Add__c);
*/
    }
    
    @isTest static void prepareTriggerTest(){
        //string JobCategory = 'Alignment based on Geo only';
        //string selectedCategory = 'C';
        
      /*  Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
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
        accC.Territory_Processed__c = false;
        Insert accC;
        string accIdC = accC.Id;
        
        //Insert Address
        Schema.Address addC11 = new Schema.Address();
        addC11.Account__c = accC.Id;
        addC11.Street = 'Hyderabad';
        addC11.ZipCode__c = 'ABCD';
       // addC11.inactive_vod__c = false;
        Insert addC11;
        
        //Insert Address
        Schema.Address addC1 = new Schema.Address();
        addC1.Account__c = accC.Id;
        addC1.Street = 'Hyderabad';
        addC1.ZipCode__c = '111000';
       // addC1.inactive_vod__c = false;
        Insert addC1;
        
        //Insert ATL
        Account_Territory_Loader_vod__c atlIC = new Account_Territory_Loader_vod__c();
        atlIC.External_ID_vod__c = accC.Id;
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
        
        ATLGeneratorNew ATLM = new ATLGeneratorNew();
        ATLM.selectedCategory = 'C';
        ATLM.previewATL = false;
        ATLM.prepareTrigger();
        string ATLQueryC = 'select Name,Territory_vod__c From Account_Territory_Loader_vod__c where External_ID_vod__c = :accIdC';
        Account_Territory_Loader_vod__c atlC = Database.query(ATLQueryC);
        system.debug(atlC);
        system.assertEquals(';Oncology;East_Neuro;', atlC.Territory_vod__c);
        
        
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
        ATLGeneratorNew.sendNotificationOnJobExecution(JobId, ContId, EmailId); 
        // we assert buy what governor limits say 
        Integer invocations = Limits.getEmailInvocations();
        Test.stopTest();
        System.assertEquals(1, invocations, 'Email has not been sent');
    }
    @isTest static void RealignTerritoryTest(){
       /* Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet);  */
        
        // For GeoSpeciality Method
        //Insert Account
        Id accrecIdA = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdA);
        Account accA = new Account();
        accA.RecordtypeId = accrecIdA;
        accA.Name = 'Test 0A';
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
        addA1.ZipCode__c = '444555';
      //  addA1.inactive_vod__c= true;
        Insert addA1;
        
        //Insert Address
        Schema.Address addA2 = new Schema.Address();
        addA2.Account__c = accA.Id;
        addA2.Street = 'Hyderabad';
        addA2.ZipCode__c = 'ABCD';
      //  addA2.inactive_vod__c= true;
        Insert addA2;
        
        //Insert Address
        Schema.Address addA3 = new Schema.Address();
        addA3.Account__c = accA2.Id;
        addA3.Street = 'Hyderabad';
        addA3.ZipCode__c = '13434';
        Insert addA3;
        
        //Insert ATL
        Account_Territory_Loader_vod__c atlIA = new Account_Territory_Loader_vod__c();
        atlIA.External_ID_vod__c = accA.Id;
        atlIA.Territory_vod__c = ';North_Cardio;East_Derm;East_onco;NewYork;West_Derm;';
        Insert atlIA;
        
        //Insert ATL
        Account_Territory_Loader_vod__c atlIA2 = new Account_Territory_Loader_vod__c();
        atlIA2.External_ID_vod__c = accA2.Id;
        atlIA2.Territory_vod__c = ';Pediatrics_geo_speciality_terr;';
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
        Geo_Specialty_Terr__c geoa2 = new Geo_Specialty_Terr__c();
        geoa2.RecordTypeId = trecIdA;
        geoa2.Name = 'North_Cardio';
        geoa2.Specialty__c = 'Cardiology';
        geoa2.Terr_Name__c = 'North_Cardio';
        geoa2.Zip_from__c = 0;
        geoa2.Zip_to__c = 46750;
        geoa2.Country__c = 'US';
        Insert geoa2;
        
        //Insert GeoSpecialty
        Geo_Specialty_Terr__c geoa1 = new Geo_Specialty_Terr__c();
        geoa1.RecordTypeId = trecIdA;
        geoa1.Name = 'NewYork';
        geoa1.Specialty__c = 'Cardiology';
        geoa1.Terr_Name__c = 'NewYork';
        geoa1.Zip__c = '444555';
        geoa1.Country__c = 'US';
        Insert geoa1;
        
        
        //Insert GeoSpecialty
        Geo_Specialty_Terr__c geoa5 = new Geo_Specialty_Terr__c();
        geoa5.RecordTypeId = trecIdA;
        geoa5.Name = 'Pediatrics_geo_speciality_terr1';
        geoa5.Specialty__c = 'Pediatrics';
        geoa5.Terr_Name__c = 'Pediatrics_geo_speciality_terr';
        geoa5.Zip__c = '13434';
        geoa5.Country__c = 'US';
        Insert geoa5;
        
        //Insert GeoSpecialty
        Geo_Specialty_Terr__c geoa6 = new Geo_Specialty_Terr__c();
        geoa6.RecordTypeId = trecIdA;
        geoa6.Name = 'NewYork';
        geoa6.Specialty__c = 'Cardiology';
        geoa6.Terr_Name__c = 'NewYork';
        geoa6.Zip__c = '12345,13434';
        geoa6.Country__c = 'US';
        Insert geoa6;
        
        //Insert GeoSpecialty
        Geo_Specialty_Terr__c geoa7 = new Geo_Specialty_Terr__c();
        geoa7.RecordTypeId = trecIdA;
        geoa7.Name = 'East_Derm';
        geoa7.Specialty__c = 'Cardiology';
        geoa7.Terr_Name__c = 'East_Derm';
        geoa7.Zip_from__c = 0;
        geoa7.Zip_to__c = 16000;
        geoa7.Country__c = 'US';
        Insert geoa7;
        
        //Insert GeoSpecialty
        Geo_Specialty_Terr__c geoa8 = new Geo_Specialty_Terr__c();
        geoa8.RecordTypeId = trecIdA;
        geoa8.Name = 'West_Derm';
        geoa8.Specialty__c = 'Cardiology';
        geoa8.Terr_Name__c = 'West_Derm';
        geoa8.Zip__c = 'ABCD';
        geoa8.Country__c = 'US';
        Insert geoa8;
        
        
        ATLGeneratorNew ATLM = new ATLGeneratorNew();
        ATLM.RealignTerritory();
        string ATLQueryA = 'select Name,Territory_vod__c From Account_Territory_Loader_vod__c where External_ID_vod__c = :accIdA';
        Account_Territory_Loader_vod__c atlA = Database.query(ATLQueryA);
        system.debug(atlA);
        system.assertEquals(';North_Cardio;East_Derm;East_onco;', atlA.Territory_vod__c);
        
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
        Schema.Address addC = new Schema.Address();
        addC.Account__c = accC.Id;
        addC.Street = 'Hyderabad';
        addC.ZipCode__c = 'ABCD';
        Insert addC;
        
        //Insert Address
        Schema.Address addC1 = new Schema.Address();
        addC1.Account__c = accC.Id;
        addC1.Street = 'Hyderabad';
        addC1.ZipCode__c = '111000';
      //  addC1.inactive_vod__c= true;
        Insert addC1;
        
        //Insert ATL
        Account_Territory_Loader_vod__c atlIC = new Account_Territory_Loader_vod__c();
        atlIC.External_ID_vod__c = accC.Id;
        atlIC.Territory_vod__c = ';Oncology;East_Neuro;';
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
        
        ATLM.RealignTerritory();
        string ATLQueryA1 = 'select Name,Territory_vod__c From Account_Territory_Loader_vod__c where External_ID_vod__c = :accIdC';
        Account_Territory_Loader_vod__c atlA1 = Database.query(ATLQueryA1);
        system.debug(atlA1);
        system.assertEquals(';Oncology;', atlA1.Territory_vod__c);
    }
    
      @isTest static void specialityPMTest(){
      /*  Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet);  
        
          
          //ProdMetrics Check	
 	       
       	list<UserTerritory2Association> UserTerr = [SELECT Id,RoleInTerritory2,Territory2id,UserId FROM UserTerritory2Association];	
		Territory2  Terr = [SELECT Id,Name,Territory2ModelId,Territory2TypeId FROM Territory2 where id=:UserTerr[0].Territory2id];
		
           //Insert Product
        product_vod__c NProd = new product_vod__c();
        NProd.name = 'Test Prod';
        insert NProd;
          
        My_Setup_Products_vod__c MProdSetup = new My_Setup_Products_vod__c();
        MProdSetup.Product_vod__c = NProd.Id;
        MProdSetup.Ownerid = UserTerr[0].UserId;
        insert MProdSetup;
		                
        //For Specialty Method
        //Insert Account
        Id accrecId = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecId);
        Account acc = new Account();
        acc.RecordtypeId = accrecId;
        acc.LastName = 'Test 0135';
        acc.Category__c = 'B';
        acc.Specialty__c = 'Cardiology';
        Insert acc;
        string accId = acc.Id;
        
        //Insert Address
        Schema.Address add = new Schema.Address();
        add.Account__c = acc.Id;
        add.Name = 'Hyderabad';
        add.ZipCode__c = 'ABCD';
        Insert add;
        
        //Insert ATL
        Account_Territory_Loader_vod__c atlI = new Account_Territory_Loader_vod__c();
        atlI.External_ID_vod__c = acc.Id;
        Insert atlI;
        
        
        //Insert speciality
        Id trecId = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geos = new Geo_Specialty_Terr__c();
        geos.RecordTypeId = trecId;
        geos.Name = 'Cardiology_Speciality';
        geos.Terr_Name__c =Terr.Name;
        geos.Specialty__c = 'Cardiology';
        geos.Country__c = 'US';
        Insert geos;
		
			//Insert Prod Metr
        Product_Metrics_vod__c ProdMtr = new Product_Metrics_vod__c();
        ProdMtr.Account__c = accId;
        ProdMtr.Products_vod__c = NProd.Id;
        insert ProdMtr;            

        
      
        
        ATLGeneratorNew ATLM = new ATLGeneratorNew();
        ATLM.previewATL = false;
        ATLM.selectedCategory = 'B';
		 ATLM.selectedProdMetrics = 'Yes';
        ATLM.prepareTrigger();
        string ATLQuery = 'select Name,Territory_vod__c From Account_Territory_Loader_vod__c where External_ID_vod__c = :accId';
        Account_Territory_Loader_vod__c atl = Database.query(ATLQuery);
        system.debug(atl);
         system.assertEquals(';North_Cardio;', atl.Territory_vod__c); 
          
        list<id> ActId = new list<id>();
        ActId.add(accId);
      
        Map<Id, String> ProdMetrlist = ATLGeneratorNew.ProdMetricsResult(ActId);
           system.debug('ProdMetrlist:' + ProdMetrlist);
 			//system.assertEquals('Cardiology', ProdMetrlist.get(accId)); 
          System.assertNotEquals(null, ProdMetrlist.get(accId));
		  */
    }
    
}