@isTest
public class ATLRulesTest {
    
    @isTest
    static void testGetAccountFields() {
        // Create CAM Settings record
        CAM_Settings__c setting = new CAM_Settings__c(Account_Fields__c = 'name, industry');
        insert setting;
        
        Test.startTest();
        List<String> accountFields = ATLRules.getAccountFields();
        Test.stopTest();
        
        
        System.assert(accountFields.contains('name'));
    }
    
    @isTest
    static void testGetAddressFields() {
        // Create CAM Settings record
        CAM_Settings__c setting = new CAM_Settings__c(Address_Fields__c = 'city_vod__c');
        insert setting;
        
        Test.startTest();
        List<String> addressFields = ATLRules.getAddressFields();
        Test.stopTest();
        
        
        
        System.assert(addressFields.contains('city_vod__c'));
    }
    
    @isTest
    static void testGetTerritories() {
        
        
        Test.startTest();
        List<String> territoryNames = ATLRules.getTerritories();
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
        Id savedRuleId = ATLRules.saveRuleRecord(rule, accountRuleCriterias, addressRuleCriterias, selectedTerritories);
        Test.stopTest();
        
        // Retrieve the updated rule to verify changes
        Rule__c updatedRule = [SELECT Id, Account_Filter_Logic__c, Address_Filter_Logic__c, TerritoryList__c FROM Rule__c WHERE Id = :savedRuleId];
        
        System.assertNotEquals(null, updatedRule);
        System.assertEquals('Account_vod__r.Name =\'test account\'', updatedRule.Account_Filter_Logic__c);
        System.assertEquals('City =\'test city\'', updatedRule.Address_Filter_Logic__c);
        System.assertEquals('cardiology,dermatology', updatedRule.TerritoryList__c);
    }
}