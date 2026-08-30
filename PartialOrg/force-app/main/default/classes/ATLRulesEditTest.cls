@isTest
public class ATLRulesEditTest {
    
    @isTest
    static void testGetAccountFields() {
        // Create CAM Settings record
        CAM_Settings__c setting = new CAM_Settings__c(Account_Fields__c = 'name, industry');
        insert setting;
        
        Test.startTest();
        List<String> accountFields = ATLRulesEdit.getAccountFields();
        Test.stopTest();
        
        
        System.assert(accountFields.contains('name'));
    }
    
    @isTest
    static void testGetAddressFields() {
        // Create CAM Settings record
        CAM_Settings__c setting = new CAM_Settings__c(Address_Fields__c = 'city_vod__c');
        insert setting;
        
        Test.startTest();
        List<String> addressFields = ATLRulesEdit.getAddressFields();
        Test.stopTest();
        
        
        
        System.assert(addressFields.contains('city_vod__c'));
    }
    
    @isTest
    static void testGetTerritories() {
        
        
        Test.startTest();
        List<String> territoryNames = ATLRulesEdit.getTerritories();
        Test.stopTest();
        
        
        System.assert(territoryNames.contains('Cardiology'));
        System.assert(territoryNames.contains('Dermatology'));
    }
    
    @isTest
    static void testSaveRuleRecord() {
        // Create test Rule and related objects
        Rule__c rule = new Rule__c(Name = 'Test Rule', Rule_Type__c = 'Base');
        insert rule;
        
        List<Rule_Criteria__c> accountRuleCriterias = new List<Rule_Criteria__c>{
            new Rule_Criteria__c(Rule__c = rule.Id, Type__c = 'Account_Criteria', Field__c = 'Name', Operator__c = '=', Value__c = 'Test Account')
        };
        List<Rule_Criteria__c> addressRuleCriterias = new List<Rule_Criteria__c>{
            new Rule_Criteria__c(Rule__c = rule.Id, Type__c = 'Address_Criteria', Field__c = 'City', Operator__c = '=', Value__c = 'Test City')
        };
        List<String> selectedTerritories = new List<String>{'cardiology', 'dermatology'};
        
        Test.startTest();
        Id savedRuleId = ATLRulesEdit.saveRuleRecord(rule, accountRuleCriterias, addressRuleCriterias, selectedTerritories);
        Test.stopTest();
        
        // Retrieve the updated rule to verify changes
        Rule__c updatedRule = [SELECT Id, Account_Filter_Logic__c, Address_Filter_Logic__c, TerritoryList__c FROM Rule__c WHERE Id = :savedRuleId];
        
        System.assertNotEquals(null, updatedRule);
        System.assertEquals('Account_vod__r.Name =\'test account\'', updatedRule.Account_Filter_Logic__c);
        System.assertEquals('City =\'test city\'', updatedRule.Address_Filter_Logic__c);
        System.assertEquals('cardiology,dermatology', updatedRule.TerritoryList__c);
    }
    
    @isTest
    static void testGetRule() {
        // Create test Rule record
        Rule__c rule = new Rule__c(Name = 'Test Rule', Rule_Type__c = 'Base');
        insert rule;
        
        Test.startTest();
        Rule__c fetchedRule = ATLRulesEdit.getRule(rule.Id);
        Test.stopTest();
        
        System.assertEquals(rule.Name, fetchedRule.Name);
        System.assertEquals(rule.Rule_Type__c, fetchedRule.Rule_Type__c);
    }
    
    @isTest
    static void testGetSelectedTerritories() {
        // Create test Rule record
        Rule__c rule = new Rule__c(Name = 'Test Rule', Rule_Type__c = 'Base', TerritoryList__c = 'cardiology,dermatology');
        insert rule;
        
        Test.startTest();
        List<String> selectedTerritories = ATLRulesEdit.getSelectedTerritories(rule.Id);
        Test.stopTest();
        
        
        System.assert(selectedTerritories.contains('cardiology'));
        System.assert(selectedTerritories.contains('dermatology'));
    }
    
    @isTest
    static void testGetAccountCriteria() {
        // Create test Rule record
        Rule__c rule = new Rule__c(Name = 'Test Rule', Rule_Type__c = 'Base');
        insert rule;
        
        // Create test Rule Criteria records
        List<Rule_Criteria__c> criteriaList = new List<Rule_Criteria__c>{
            new Rule_Criteria__c(Rule__c = rule.Id, Type__c = 'Account_Criteria', Field__c = 'Name', Operator__c = '=', Value__c = 'Test Account')
        };
        insert criteriaList;
        
        Test.startTest();
        List<Rule_Criteria__c> accountCriteria = ATLRulesEdit.getAccountCriteria(rule.Id);
        Test.stopTest();
        
        
        System.assertEquals('Name', accountCriteria[0].Field__c);
        System.assertEquals('=', accountCriteria[0].Operator__c);
        System.assertEquals('Test Account', accountCriteria[0].Value__c);
    }
    
    @isTest
    static void testGetAddressCriteria() {
        // Create test Rule record
        Rule__c rule = new Rule__c(Name = 'Test Rule', Rule_Type__c = 'Base');
        insert rule;
        
        // Create test Rule Criteria records
        List<Rule_Criteria__c> criteriaList = new List<Rule_Criteria__c>{
            new Rule_Criteria__c(Rule__c = rule.Id, Type__c = 'Address_Criteria', Field__c = 'City', Operator__c = '=', Value__c = 'Test City')
        };
        insert criteriaList;
        
        Test.startTest();
        List<Rule_Criteria__c> addressCriteria = ATLRulesEdit.getAddressCriteria(rule.Id);
        Test.stopTest();
        
        
        System.assertEquals('City', addressCriteria[0].Field__c);
        System.assertEquals('=', addressCriteria[0].Operator__c);
        System.assertEquals('Test City', addressCriteria[0].Value__c);
    }

}