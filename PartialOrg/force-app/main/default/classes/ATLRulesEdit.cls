public with sharing class ATLRulesEdit {
    
    @AuraEnabled(cacheable=true)
    public static List<String> getAccountFields() {
        //Custom setting account field values
        CAM_Settings__c settingInstance = CAM_Settings__c.getInstance(UserInfo.getUserId());
        String fieldValue = settingInstance.Account_Fields__c.toLowercase();
        List<String> accountFieldValue = new List<String>();
        if(fieldValue != null) {
            accountFieldValue = fieldValue.split(',');
        }
        //Account field values
        List<String> fieldNames = new List<String>();
        Map<String, Schema.SObjectType> schemaMap = Schema.getGlobalDescribe();
        Schema.SObjectType accountSchema = schemaMap.get('Account');
        Map<String, Schema.SObjectField> fieldMap = accountSchema.getDescribe().fields.getMap();
        
        for(String fieldName : fieldMap.keySet()) {
            if(accountFieldValue.contains(fieldName)){
                fieldNames.add(fieldName);
            }
        }
        
        return fieldNames;
    }
    
    @AuraEnabled(cacheable=true)
    public static List<String> getAddressFields() {
        //Custom setting account field values
        CAM_Settings__c settingInstance = CAM_Settings__c.getInstance(UserInfo.getUserId());
        String fieldValue = settingInstance.Address_Fields__c.toLowercase();
        List<String> addressFieldValue = new List<String>();
        if(fieldValue != null) {
            addressFieldValue = fieldValue.split(',');
        }
        //Account field values
        List<String> fieldNames = new List<String>();
        Map<String, Schema.SObjectType> schemaMap = Schema.getGlobalDescribe();
        Schema.SObjectType accountSchema = schemaMap.get('Address_vod__c');
        Map<String, Schema.SObjectField> fieldMap = accountSchema.getDescribe().fields.getMap();
        
        for(String fieldName : fieldMap.keySet()) {
            if(addressFieldValue.contains(fieldName)){
                fieldNames.add(fieldName);
            }
        }
        
        return fieldNames;
    }
    
    @AuraEnabled(cacheable=true)
    public static List<String> getTerritories() {
        List<String> territoryNames = new List<String>();
        // Assuming there's a Name field in Territory__c
        for(Territory2 territory : [SELECT name FROM Territory2 ORDER BY Name]) {
            territoryNames.add(territory.Name);
        }
        return territoryNames;
    }
    
    @AuraEnabled
    public static Rule__c getRule(Id ruleId) {
        return [SELECT Id, Name, Start_Date__c, End_Date__c, Status__c,Rule_Type__c,Account_Category__c,Account_Hierarchy_Rule__c FROM Rule__c WHERE Id = :ruleId];
    }
    
    @AuraEnabled
    public static List<string> getSelectedTerritories(Id ruleId){
        Rule__c rule = [SELECT Id, TerritoryList__c FROM Rule__c WHERE Id = :ruleId];
        list<string> selectedTerritories = rule.TerritoryList__c.split(',');
        return selectedTerritories;
    }
    
    @AuraEnabled
    public static List<Rule_Criteria__c> getAccountCriteria(Id ruleId) {
        return [SELECT Type__c,Field__c,Operator__c,Value__c FROM Rule_Criteria__c WHERE Type__c = 'Account_Criteria' and Rule__c = :ruleId];
    }
    
    @AuraEnabled
    public static List<Rule_Criteria__c> getAddressCriteria(Id ruleId) {
        return [SELECT Type__c,Field__c,Operator__c,Value__c FROM Rule_Criteria__c WHERE Type__c = 'Address_Criteria' and Rule__c = :ruleId];
    }
    
    @AuraEnabled
    public static Id saveRuleRecord(Rule__c rule, List<Rule_Criteria__c> accountruleCriterias,List<Rule_Criteria__c> addressruleCriterias,List<string> selectedTerritories) {
        try {
            upsert rule;
            
            string ruleId = rule.Id;
            
            // Check if there are Rule_Criteria__c records related to the rule
            List<Rule_Criteria__c> existingCriteria = [SELECT Id FROM Rule_Criteria__c WHERE Rule__c = :ruleId];
            
            // Delete existing Rule_Criteria__c records if they exist
            if (!existingCriteria.isEmpty()) {
                delete existingCriteria;
            }
            
            List<Rule_Criteria__c> ruleCriteriaList = new List<Rule_Criteria__c>();
            for(Rule_Criteria__c rcacc: accountruleCriterias){
                Rule_Criteria__c ruleCriteria = new Rule_Criteria__c();
                ruleCriteria.Rule__c = rule.Id;
                ruleCriteria.Type__c = rcacc.Type__c;
                ruleCriteria.Field__c = rcacc.Field__c;
                ruleCriteria.Operator__c = rcacc.Operator__c;
                ruleCriteria.Value__c = rcacc.Value__c;
                ruleCriteriaList.add(ruleCriteria);
            }
            
            for(Rule_Criteria__c rcadd: addressruleCriterias){
                Rule_Criteria__c ruleCriteria = new Rule_Criteria__c();
                ruleCriteria.Rule__c = rule.Id;
                ruleCriteria.Type__c = rcadd.Type__c;
                ruleCriteria.Field__c = rcadd.Field__c;
                ruleCriteria.Operator__c = rcadd.Operator__c;
                ruleCriteria.Value__c = rcadd.Value__c;
                ruleCriteriaList.add(ruleCriteria);
            }
            upsert ruleCriteriaList;
            
            
            string accountFilterLogic;
            string addressFilterLogic;
            string valuestoUse;
            for(Rule_Criteria__c rc: [SELECT Type__c,Field__c,Operator__c,Value__c FROM Rule_Criteria__c WHERE Rule__c =:ruleId]){
                string values = rc.Value__c.toLowerCase();
                if(values == 'true' || values == 'false'){
                    valuestoUse = values;
                }
                else{
                    List<String> items = values.split(',');
                    List<string> formatedvalues = new List<string>();
                    for(string item: items){
                        string formatedvalue = '\''+item+ '\'';
                        formatedvalues.add(formatedvalue);
                    }
                    valuestoUse = String.join(formatedvalues, ','); 
                }
                
                if(rc.Type__c == 'Account_Criteria'){
                    if(String.isBlank(accountFilterLogic)){
                        if(rc.Operator__c == '=' || rc.Operator__c == '!='){
                            accountFilterLogic = 'Account_vod__r.'+rc.Field__c + ' ' + rc.Operator__c  + valuestoUse;
                        }
                        else{
                            accountFilterLogic = 'Account_vod__r.'+rc.Field__c + ' ' + rc.Operator__c  +'(' + valuestoUse +')';
                        }
                    }
                    else{
                        if(rc.Operator__c == '=' || rc.Operator__c == '!='){
                            accountFilterLogic = accountFilterLogic + ' and '+'Account_vod__r.'+rc.Field__c + ' ' + rc.Operator__c  + valuestoUse;
                        }
                        else{
                            accountFilterLogic = accountFilterLogic + ' and '+'Account_vod__r.'+rc.Field__c + ' ' + rc.Operator__c  +'(' + valuestoUse +')';
                        } 
                    }
                }
                if(rc.Type__c == 'Address_Criteria'){
                    if(String.isBlank(addressFilterLogic)){
                        if(rc.Operator__c == '=' || rc.Operator__c == '!='){
                            addressFilterLogic = rc.Field__c + ' ' + rc.Operator__c  + valuestoUse;
                        }
                        else{
                            addressFilterLogic = rc.Field__c + ' ' + rc.Operator__c  +'(' + valuestoUse +')';
                        }
                    }
                    else{
                        if(rc.Operator__c == '=' || rc.Operator__c == '!='){
                            addressFilterLogic = addressFilterLogic + ' and '+rc.Field__c + ' ' + rc.Operator__c  + valuestoUse;
                        }
                        else{
                            addressFilterLogic = addressFilterLogic + ' and '+rc.Field__c + ' ' + rc.Operator__c  +'(' + valuestoUse +')';
                        } 
                    }
                }
                
            }
            
            string TerritoryList = String.join(selectedTerritories, ';');
            
            Rule__c updaterule = new Rule__c();
            updaterule.Id = rule.Id;
            updaterule.Account_Filter_Logic__c = accountFilterLogic;
            updaterule.Address_Filter_Logic__c = addressFilterLogic;
            updaterule.TerritoryList__c = TerritoryList;
            
            if(rule.Rule_Type__c == 'Base'){
                updaterule.Account_Hierarchy_Rule__c = null;
            }
            if(rule.Rule_Type__c == 'Hierarchy'){
                updaterule.Account_Category__c = null;
                
            }
            upsert updaterule;
            
            
            return rule.Id;
            
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
    
}