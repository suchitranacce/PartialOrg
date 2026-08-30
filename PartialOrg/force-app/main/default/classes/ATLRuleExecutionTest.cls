@isTest
public class ATLRuleExecutionTest {

   
  @isTest static void testRuleaccess() {
    /*  Veeva_Settings_vod__c VeevaSet  = new Veeva_Settings_vod__c();         
        VeevaSet.SetupOwnerId = UserInfo.getUserId();        
        VeevaSet.DATA_CHANGE_REQUEST_MODE_vod__c = 2.0;        
        insert VeevaSet;
        
        Veeva_Settings_vod__c vsc = Veeva_Settings_vod__c.getInstance(UserInfo.getUserId());
        Decimal chk =  vsc.DATA_CHANGE_REQUEST_MODE_vod__c;
        system.debug('Chk VSC: ' + vsc);
        system.debug('Chk Results: ' + chk);
        system.debug('VeevaSet: ' + VeevaSet); */
        
      // Create test data        
       
        Rule__c testRule = new Rule__c(
            Name = 'Test Rule',
            Status__c = 'Active',
            Start_Date__c = Date.today(),
            End_Date__c = Date.today().addDays(10),
            Account_Category__c='C',
            Rule_Type__c = 'Base', // or 'Hierarchy'
            TerritoryList__c='Pennsylvania',
            Account_Filter_Logic__c = 'Account_vod__r.Specialty_1_vod__c =\'Oncology\'',
            Address_Filter_Logic__c = 'primary_vod__c =true'
            // Add other required fields
        );
        insert testRule;
      
       Rule__c testRule1 = new Rule__c(
            Name = 'Test Rule1',
            Status__c = 'Active',
            Start_Date__c = Date.today(),
            End_Date__c = Date.today().addDays(10),
            Account_Category__c='C',
            Rule_Type__c = 'Base', // or 'Hierarchy'
            TerritoryList__c='Pennsylvania',
            Account_Filter_Logic__c = 'Account_vod__r.Specialty_1_vod__c =\'Oncology\''
             // Add other required fields
        );
        insert testRule1;

        // Create test Address_vod__c record if needed
        // Create test Account record if needed
       
        //Insert Account
        Id accrecId = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecId);
        Account acc = new Account();
        acc.RecordtypeId = accrecId;
        acc.Name = '013512';
      //acc.FirstName = 'Test';
        acc.Specialty__c = 'Oncology';
        acc.Territory_Processed__c = false;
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
      
      //Insert Account
        Id accrecId1 = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Professional').getRecordTypeId();
        system.debug(accrecId);
        Account acc1 = new Account();
        acc1.RecordtypeId = accrecId;
        acc1.Name = '013512';
     // acc1.FirstName = 'Test1';
        acc1.Specialty__c = 'Oncology';
        acc1.Territory_Processed__c = false;
        //acc.External_ID_vod__c = '30000156';
        //acc.Do_Not_Create_Child_Account_vod__c = true;
        Insert acc1;
        string accId1 = acc1.Id;
       

        // Instantiate the class
        Test.startTest();
        ATLRuleExecution ruleExecution = new ATLRuleExecution();

        // Call the method to test
        ruleExecution.Ruleaccess();

        // Perform assertions to verify the behavior
        // Example:
        // System.assertEquals(expectedValue, actualValue);
        
         string ActQuery = 'select Name,Category__c,Rule_Territory_List__c From Account where Id = :accId';
        Account atl = Database.query(ActQuery);
        system.debug(atl);
        system.assertEquals('C', atl.Category__c);

        

        Test.stopTest();
    }
}