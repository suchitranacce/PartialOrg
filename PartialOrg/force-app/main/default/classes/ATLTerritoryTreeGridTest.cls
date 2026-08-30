@isTest
public class ATLTerritoryTreeGridTest {
    @isTest static void getLocationTest(){
        //Territory2Model terrModel = new Territory2Model(DeveloperName='ModelName', Name='Name');
        //insert terrModel ;
        
        //Territory2 objTerr = new Territory2( Name='Dermatology', DeveloperName = 'TestTerritory', Territory2ModelId=terrModel.Id,  Territory2TypeId='0M5S0000000DSsRKAW' );
        //insert objTerr;
        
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
        
        //For Specialty Method
        //Insert Account
        Id accrecId = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecId);
        Account acc = new Account();
        acc.RecordtypeId = accrecId;
        acc.Name = 'Test 0135';
        acc.Category__c = 'B';
        acc.Specialty__c = 'Oncology';
        Insert acc;
        string accId = acc.Id;
        
        //Insert Address
        Schema.Address add = new Schema.Address();
        add.Account__c = acc.Id;
        add.Street = 'Hyderabad';
        add.ZipCode__c = 'ABCD';
        Insert add;
        
        //Insert speciality
        Id trecId1 = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geos1 = new Geo_Specialty_Terr__c();
        geos1.RecordTypeId = trecId1;
        geos1.Name = 'Dermatology';
        geos1.Terr_Name__c = 'Dermatology';
        geos1.Specialty__c = 'Oncology';
        geos1.Country__c = 'US';
        Insert geos1;
        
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
        
        //Insert Geo
        Id trecIdC = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo').getRecordTypeId();
        Geo_Specialty_Terr__c geoc = new Geo_Specialty_Terr__c();
        geoc.RecordTypeId = trecIdC;
        geoc.Name = 'Oncology_geo';
        geoc.Terr_Name__c = 'Oncology';
        geoc.Zip__c = 'ABCD';
        geoc.Country__c = 'US';
        Insert geoc;
        
        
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
        
        //Insert Address
        Schema.Address addA = new Schema.Address();
        addA.Account__c = accA.Id;
        addA.Street = 'Hyderabad';
        addA.ZipCode__c = '07860';
        Insert addA;
        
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
        
        //Insert ParentAccount
        Id accrecIdA1 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Hospital').getRecordTypeId();
        system.debug(accrecIdA1);
        Account accA1 = new Account();
        accA1.RecordtypeId = accrecIdA1;
        accA1.Name = 'Test 0A';
        accA1.Category__c = 'A';
        accA1.Specialty__c = 'Cardiology';
        Insert accA1;
        
        //Insert Address
        Schema.Address addA1 = new Schema.Address();
        addA1.Account__c = accA1.Id;
        addA1.Street = 'Hyderabad';
        addA1.ZipCode__c = '07860';
        Insert addA1;
        
        //Insert child Account
        Id accrecIdAc = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdAc);
        Account accD = new Account();
        accD.RecordtypeId = accrecIdAc;
        accD.Name = 'Test 0D';
        accD.Category__c = 'D';
        accD.Specialty__c = 'Cardiology';
        accD.ParentId = accA1.Id;
        Insert accD;
        
        //Insert Address
        Schema.Address addD = new Schema.Address();
        addD.Account__c = accD.Id;
        addD.Street = 'Hyderabad';
        addD.ZipCode__c = '07860';
        Insert addD;
        
        //Insert ParentAccount
        Id accrecIdA2 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Hospital').getRecordTypeId();
        system.debug(accrecIdA2);
        Account accA2 = new Account();
        accA2.RecordtypeId = accrecIdA2;
        accA2.Name = 'Test 0B';
        accA2.Category__c = 'B';
        accA2.Specialty__c = 'Oncology';
        Insert accA2;
        
        //Insert Address
        Schema.Address addA2 = new Schema.Address();
        addA2.Account__c = accA2.Id;
        addA2.Street = 'Hyderabad';
        addA2.ZipCode__c = 'ABCD';
        Insert addA2;
        
        //Insert child Account
        Id accrecIdAc1 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdAc1);
        Account accD1 = new Account();
        accD1.RecordtypeId = accrecIdAc1;
        accD1.Name = 'Test 0D1';
        accD1.Category__c = 'D';
        accD1.Specialty__c = 'Cardiology';
        accD1.ParentId = accA2.Id;
        Insert accD1;
        
        //Insert Address
        Schema.Address addD1 = new Schema.Address();
        addD1.Account__c = accD1.Id;
        addD1.Street = 'Hyderabad';
        addD1.ZipCode__c = 'ABCD';
        Insert addD1;
        
        //Insert ParentAccount
        Id accrecIdA3 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Hospital').getRecordTypeId();
        system.debug(accrecIdA3);
        Account accA3 = new Account();
        accA3.RecordtypeId = accrecIdA3;
        accA3.Name = 'Test 0C';
        accA3.Category__c = 'C';
        accA3.Specialty__c = 'Oncology';
        Insert accA3;
        
        //Insert Address
        Schema.Address addA3 = new Schema.Address();
        addA3.Account__c = accA3.Id;
        addA3.Street = 'Hyderabad';
        addA3.ZipCode__c = 'ABCD';
        Insert addA3;
        
        //Insert child Account
        Id accrecIdAc3 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecIdAc3);
        Account accD2 = new Account();
        accD2.RecordtypeId = accrecIdAc3;
        accD2.Name = 'Test 0D2';
        accD2.Category__c = 'D';
        accD2.Specialty__c = 'Cardiology';
        accD2.ParentId = accA3.Id;
        Insert accD2;
        
        //Insert Address
        Schema.Address addD2 = new Schema.Address();
        addD2.Account__c = accD2.Id;
        addD2.Street = 'Hyderabad';
        addD2.ZipCode__c = 'ABCD';
        Insert addD2;
        
        //Territory2Model terrModel = new Territory2Model(DeveloperName='ModelName', Name='Name');
        //insert terrModel ;
        //Dermatology_CatB
        ObjectTerritory2Association objObjectTerritory2AssociationD = new ObjectTerritory2Association(ObjectId = acc.Id, Territory2Id = '0MIS0000000DGp8OAG', AssociationCause='Territory2Manual' );
        insert objObjectTerritory2AssociationD;
        
        //Oncology_CatC
        ObjectTerritory2Association objObjectTerritory2AssociationO = new ObjectTerritory2Association(ObjectId = accC.Id, Territory2Id = '0MIS0000000DGoyOAG', AssociationCause='Territory2Manual' );
        insert objObjectTerritory2AssociationO;
        
        //East_onco_CatA
        ObjectTerritory2Association objObjectTerritory2AssociationEO = new ObjectTerritory2Association(ObjectId = accA.Id, Territory2Id = '0MIS0000000DI0TOAW', AssociationCause='Territory2Manual' );
        insert objObjectTerritory2AssociationEO;
        
        //North_Cardio_CatA
        ObjectTerritory2Association objObjectTerritory2AssociationNC = new ObjectTerritory2Association(ObjectId = accA.Id, Territory2Id = '0MIS0000000DGpIOAW', AssociationCause='Territory2Manual' );
        insert objObjectTerritory2AssociationNC;
        
        //East_onco_CatDA
        ObjectTerritory2Association objObjectTerritory2AssociationEOchild = new ObjectTerritory2Association(ObjectId = accD.Id, Territory2Id = '0MIS0000000DI0TOAW', AssociationCause='Territory2Manual' );
        insert objObjectTerritory2AssociationEOchild;
        
        //North_Cardio_CatDA
        ObjectTerritory2Association objObjectTerritory2AssociationNCchild = new ObjectTerritory2Association(ObjectId = accD.Id, Territory2Id = '0MIS0000000DGpIOAW', AssociationCause='Territory2Manual' );
        insert objObjectTerritory2AssociationNCchild;
        
        //Dermatology_CatDB
        ObjectTerritory2Association objObjectTerritory2AssociationDchild = new ObjectTerritory2Association(ObjectId = accD1.Id, Territory2Id = '0MIS0000000DGp8OAG', AssociationCause='Territory2Manual' );
        insert objObjectTerritory2AssociationDchild;
        
        //Oncology_CatC
        ObjectTerritory2Association objObjectTerritory2AssociationOChild = new ObjectTerritory2Association(ObjectId = accD2.Id, Territory2Id = '0MIS0000000DGoyOAG', AssociationCause='Territory2Manual' );
        insert objObjectTerritory2AssociationOchild;
        
        ATLTerritoryTreeGrid.accountDataTableWrapper returnData = ATLTerritoryTreeGrid.getLocation('Dermatology', 1);
        system.assertEquals(2, returnData.totalRecords);
        
        ATLTerritoryTreeGrid.accountDataTableWrapper returnData1 = ATLTerritoryTreeGrid.getLocation('Oncology', 1);
        system.assertEquals(2, returnData1.totalRecords);
        
        ATLTerritoryTreeGrid.accountDataTableWrapper returnData2 = ATLTerritoryTreeGrid.getLocation('East_onco', 1);
        system.assertEquals(2, returnData2.totalRecords);
        
        ATLTerritoryTreeGrid.accountDataTableWrapper returnData3 = ATLTerritoryTreeGrid.getLocation('North_Cardio', 1);
        system.assertEquals(2, returnData3.totalRecords);
    }
    
    @isTest static void getShapeTest(){
        
        Polygon_Shape__c p1 = new Polygon_Shape__c();
        p1.name = 'California';
        p1.type__c = 'Polygon';
        p1.strokeColor__c = 'black';
        p1.strokeOpacity__c = 0.45;
        p1.strokeWeight__c = 2.0;
        p1.fillColor__c = 'orange';
        p1.fillOpacity__c = 0.50;
        p1.City__c = 'Los Angeles';
        p1.Country__c = 'USA';
        insert p1;
        
        Paths__c path5 = new Paths__c();
        path5.lat__c = 37.082017;
        path5.lng__c = -114.076816;
        path5.Order__c = 1;
        path5.Polygon_Shape__c = p1.Id;
        insert path5;
        Paths__c path7 = new Paths__c();
        path7.lat__c = 32.812422;
        path7.lng__c = -114.576884;
        path7.Order__c = 2;
        path7.Polygon_Shape__c = p1.Id;
        insert path7;
        Paths__c path8 = new Paths__c();
        path8.lat__c = 32.613119;
        path8.lng__c = -117.156184;
        path8.Order__c = 3;
        path8.Polygon_Shape__c = p1.Id;
        insert path8;
        Paths__c path9 = new Paths__c();
        path9.lat__c = 35.875785;
        path9.lng__c = -121.393605;
        path9.Order__c = 4;
        path9.Polygon_Shape__c = p1.Id;
        insert path9;
        
        //List<string> TerritoryassignedList = new List<string>{'California','Cardiology','Dermatology','East_Derm','East_Neuro','East_onco','Emergency_Medicine_Terr','Neurology','NewYork','North_Cardio'};
        List<string> TerritoryassignedList = new List<string>{'California'};
            ATLTerritoryTreeGrid.shapeWrapper returnData = ATLTerritoryTreeGrid.getShape(TerritoryassignedList);
        double returnvalue = returnData.mapMarker1[0].strokeWeight;
        system.assertEquals(2.0, returnvalue);
        
        MapIcon__c IconreturnData1 = new MapIcon__c();
        IconreturnData1.Name = 'Oncology';
        IconreturnData1.path__c = 'M 125,5 155,90 245,90 175,145 200,230 125,180 50,230 75,145 5,90 95,90 z';
        IconreturnData1.fillColor__c = 'Navy';
        IconreturnData1.fillOpacity__c = 0.8;
        IconreturnData1.strokeWeight__c = 0;
        IconreturnData1.scale__c = 0.10;
        IconreturnData1.x__c = 122.5;
        IconreturnData1.y__c = 115;
        IconreturnData1.Country__c = 'USA';
        IconreturnData1.City__c = 'Detroit';
        insert IconreturnData1;
        
        List<string> TerritoryassignedList1 = new List<string>{'Oncology'}; 
            ATLTerritoryTreeGrid.shapeWrapper returnData1 = ATLTerritoryTreeGrid.getShape(TerritoryassignedList1);
        string returnvalue1 = returnData1.mapMarker2[0].location.Country;
        system.assertEquals('USA', returnvalue1);
        
    }
    
    @isTest static void TerritoryTreeTest(){
        
       /* Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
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
        addC.ZipCode__c = '6677';
        Insert addC;
        
        //Oncology_CatC
        ObjectTerritory2Association objObjectTerritory2AssociationO = new ObjectTerritory2Association(ObjectId = accC.Id, Territory2Id = '0MIS0000000DGp3OAG', AssociationCause='Territory2Manual' );
        insert objObjectTerritory2AssociationO;
        
        List<string> TerritoryassignedList2 = new List<string>{'Oncology'}; 
            List<ATLTerritoryTreeGrid.item> returnData2 = ATLTerritoryTreeGrid.TerritoryTree();
        system.assertEquals(1, returnData2[0].Accountsize);
    }

}