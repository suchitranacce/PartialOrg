// RuleEditComponentController.cls
public class RuleEditComponentController {
    @AuraEnabled
    public static Rule__c getRule(Id ruleId) {
        return [SELECT Id, Name, Start_Date__c, End_Date__c, Status__c FROM Rule__c WHERE Id = :ruleId];
    }

    @AuraEnabled
    public static id updateRule(Rule__c rule) {
        try {
            update rule;
            return rule.id;
        } catch (Exception e) {
            throw new AuraHandledException('Error updating Rule: ' + e.getMessage());
        }
    }
}