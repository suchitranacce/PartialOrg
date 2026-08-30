public with sharing class FetchContacts {
        @AuraEnabled(cacheable=true)
        public static List<contact> fetchContactList() {
            return [select id,name from contact with User_mode limit 10];
        }
    }