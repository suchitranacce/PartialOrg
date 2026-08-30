public class RuleViewController {
    @AuraEnabled
    public static Rule__c getRule(Id ruleId) {
        return [SELECT Id, Name, Start_Date__c, End_Date__c, Status__c FROM Rule__c WHERE Id = :ruleId];
    }

}