public with sharing class getContacts {
    @AuraEnabled (cacheable = true)
    public static list<contact> getContacts(){
        try {
            return [select id,name,title from contact limit 10];

        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
    
}