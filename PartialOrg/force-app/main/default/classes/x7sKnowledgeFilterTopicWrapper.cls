public with sharing class x7sKnowledgeFilterTopicWrapper {
    @AuraEnabled
    @TestVisible public String topicName { get; set; }

    @AuraEnabled
    @TestVisible public String topicId { get; set; }

    @AuraEnabled
    @TestVisible public List<x7sKnowledgeFilterTopicWrapper> childTopicList { get; set; }

    public x7sKnowledgeFilterTopicWrapper(String Name, String Id) {
        topicName = Name;
        topicId = Id;
        childTopicList = new List<x7sKnowledgeFilterTopicWrapper>();
    }

}