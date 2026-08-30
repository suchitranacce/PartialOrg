public class ATLRulesView {
    @AuraEnabled
    public static Rule__c getRule(Id ruleId) {
        return [SELECT Id, Name, Start_Date__c, End_Date__c, Status__c,Rule_Type__c,Account_Category__c,Account_Hierarchy_Rule__c,TerritoryList__c FROM Rule__c WHERE Id = :ruleId];
    }
    
    @AuraEnabled
    public static List<Rule_Criteria__c> getAccountCriteria(Id ruleId) {
        return [SELECT Type__c,Field__c,Operator__c,Value__c FROM Rule_Criteria__c WHERE Type__c = 'Account_Criteria' and Rule__c = :ruleId];
    }
    
    @AuraEnabled
    public static List<Rule_Criteria__c> getAddressCriteria(Id ruleId) {
        return [SELECT Type__c,Field__c,Operator__c,Value__c FROM Rule_Criteria__c WHERE Type__c = 'Address_Criteria' and Rule__c = :ruleId];
    }

}