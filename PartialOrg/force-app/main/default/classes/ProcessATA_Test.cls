@isTest
public class ProcessATA_Test {
    
    @isTest static void testUpdateAccountATLTracking() {
        
        
     /*   Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet); */
        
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
        boolean extmode = true;
        boolean extmode1 = false;
        
        //Insert Address
        Schema.Address add = new Schema.Address();
        // add.External_ID_vod__c = '30000155';
        add.Account__c = acc.Id;
        add.Street = 'Hyderabad';
        add.ZipCode__c = 'ABCD';
        Insert add;
        
        Set<Id> acctIds = new Set<Id>();
        acctIds.add(acc.Id);
        
        //Insert ATL
        Account_Territory_Alignment__c atlI = new Account_Territory_Alignment__c();
        atlI.External_ID__c = acc.Id;
        atlI.Account__c = acc.Id;
        atlI.Territory_To_Add__c = ';North_Cardio;';
        atlI.Territory_To_Drop__c = ';Cardiology;';
        atlI.Territory_list__c = ';Cardiology;South_Cardio;';
        Insert atlI;
        
        List<Account_Territory_Alignment__c> actloader = new list<Account_Territory_Alignment__c>();
        actloader.add(atlI);
        
        //Insert speciality
        Id trecId = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Speciality').getRecordTypeId();
        Geo_Specialty_Terr__c geos = new Geo_Specialty_Terr__c();
        geos.RecordTypeId = trecId;
        geos.Name = 'Cardiology_Speciality';
        geos.Terr_Name__c = 'South_Cardio';
        geos.Specialty__c = 'Oncology';
        geos.Country__c = 'US';
        Insert geos;
        
        Test.startTest();
        //  ATLGeneratorNew.sendNotificationOnJobExecution(JobId, ContId, EmailId); 
        ProcessATA.processATA(actloader, acctIds, extmode);
        
        
        
        list<String> names= new list<String>();
        names.add('South_Cardio');
        
        List<Map<Id, Map<String, String>>> allTerritories = new List<Map<Id, Map<String, String>>>();        
        List<Map<String, Map<String, String>>> allTerritoryByName = new List<Map<String, Map<String, String>>>();
        Map<String, Map<String, String>> allTerritoryByNameMap = new Map<String, Map<String, String>>();
        List<Map<String,Group>> allGroupsByRelated =  new List<Map<String,Group>> ();
        
        Map<Id, Map<String, String>> territories = TerritoryManagementFactory.getInstance().getTerritoriesByNames(new List<String>(names));
        system.debug('Details: '+ territories.keySet());
        
        allTerritories.add(territories);
        
        // Create a Map that is by territory name and not id,  makes it easier to lookup            
        Map<String, Map<String, String>> territoryByName = new Map<String,Map<String, String>> ();
        
        for (Map<String, String> terr : territories.values()) {
            territoryByName.put(terr.get('Name'), terr);
            allTerritoryByNameMap.put(terr.get('Name'), terr);
            
        }
        allTerritoryByName.add(territoryByName);
        
        //Map<Id,Group> groups = new Map<Id,Group>([Select Id, RelatedId from Group where Type = 'TerritoryAndSubordinates' and RelatedId in :territories.keySet()]);
        Map<Id,Group> groups = new Map<Id,Group>([Select Id, RelatedId from Group where Type = 'Territory' and RelatedId in :territories.keySet()]);
        
        
        //Make a map of groups by territory id so that it is easier to lookup
        Map<String, Group> groupsByRelated =  new Map<String,Group> ();
        for (Group grp : groups.values()) {
            groupsByRelated.put(grp.RelatedId, grp);
        }
        allGroupsByRelated.add(groupsByRelated);
        
        system.debug('allTerritoryByName: ' +allTerritoryByName);
        system.debug('allGroupsByRelated: ' + allGroupsByRelated);
        system.debug('territoryByName: ' + territoryByName);
        
        ProcessATA.processATLTM1(actloader, acctIds, allTerritoryByName, allGroupsByRelated, extmode);
        Test.stopTest();
        
        
    }
    
    @isTest static void testHaveAccountATLTracking() {
        /*
Veeva_Settings_vod__c settings = Veeva_Settings_vod__c.getInstance();
settings.ATL_LAST_UPDATE_TRACKING_vod__c = true;
upsert settings;

System.assert(processATA.haveAccountATLTracking());

settings.ATL_LAST_UPDATE_TRACKING_vod__c = false;
upsert settings;
System.assert( ! processATA.haveAccountATLTracking() );
*/
    }
    
}