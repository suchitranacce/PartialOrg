@isTest
private class ATLRulesViewTest {
    @isTest
    static void testGetRule() {
        // Create test data
        Rule__c testRule = new Rule__c(Name = 'Test Rule', Start_Date__c = Date.today(), End_Date__c = Date.today().addDays(30), Status__c = 'Active', Rule_Type__c = 'Base');
        insert testRule;
        
        // Call the method being tested
        Rule__c resultRule = ATLRulesView.getRule(testRule.Id);
        
        // Assert that the returned rule matches the test data
        System.assertEquals('Test Rule', resultRule.Name);
        // Add more assertions for other fields if necessary
    }
    
    @isTest
    static void testGetAccountCriteria() {
        // Create test data
        Rule__c testRule = new Rule__c(Name = 'Test Rule', Start_Date__c = Date.today(), End_Date__c = Date.today().addDays(30), Status__c = 'Active');
        insert testRule;
        
        Rule_Criteria__c testCriteria = new Rule_Criteria__c(Rule__c = testRule.Id, Type__c = 'Account_Criteria', Field__c = 'Name', Operator__c = '=', Value__c = 'Test Account');
        insert testCriteria;
        
        // Call the method being tested
        List<Rule_Criteria__c> resultCriteria = ATLRulesView.getAccountCriteria(testRule.Id);
        
        
        System.assertEquals('Account_Criteria', resultCriteria[0].Type__c);
        // Add more assertions for other fields if necessary
    }
    
    @isTest
    static void testGetAddressCriteria() {
        // Create test data
        Rule__c testRule = new Rule__c(Name = 'Test Rule', Start_Date__c = Date.today(), End_Date__c = Date.today().addDays(30), Status__c = 'Active');
        insert testRule;
        
        Rule_Criteria__c testCriteria = new Rule_Criteria__c(Rule__c = testRule.Id, Type__c = 'Address_Criteria', Field__c = 'City', Operator__c = '=', Value__c = 'Test City');
        insert testCriteria;
        
        // Call the method being tested
        List<Rule_Criteria__c> resultCriteria = ATLRulesView.getAddressCriteria(testRule.Id);
        
        
        System.assertEquals('Address_Criteria', resultCriteria[0].Type__c);
        // Add more assertions for other fields if necessary
    }
}