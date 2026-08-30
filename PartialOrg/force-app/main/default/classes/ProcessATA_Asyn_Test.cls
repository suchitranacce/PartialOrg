@isTest
private class ProcessATA_Asyn_Test {
    // Test method to cover ProcessATA_Asyn class
    @isTest
    static void testProcessATA_Asyn() {
        // Create test data
        List<Account_Territory_Alignment__c> loaders = new List<Account_Territory_Alignment__c>();
        Account_Territory_Alignment__c loader1 = new Account_Territory_Alignment__c(
            Account__c = 'TestAccount1',
            Territory_List__c = 'TestTerritory1',
            Territory_To_Add__c = 'TestTerritory2',
            Territory_To_Drop__c = 'TestTerritory3'
        );
        loaders.add(loader1);
        String xmlInput = ProcessATA_Asyn.write(loaders);
        Set<Id> accountIds = new Set<Id>{'AccountId1', 'AccountId2'};
        boolean extendATLMode = true;
        
        // Call the method to be tested
        Test.startTest();
        ProcessATA_Asyn.ProcessATA_Asyn(xmlInput, accountIds, extendATLMode);
        Test.stopTest();
        
        // Add assertions here to verify the expected behavior
        // For example:
        // 1. Verify if the asynchronous process has been initiated correctly.
        // 2. Verify if the data has been processed as expected.
        // 3. Verify if any updates or inserts have been made to the database.
    }
}