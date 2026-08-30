public class AccountRecordAccess_X7sHub  {

    public static void shareRecords(List<Account> accounts) {
        // Get a set of the ultimate parents IDs
        Set<String> ultimateParentIds = new Set<String>();
        for(Account acc: accounts){
            // Only get ultimate parent IDs that are not empty
            if(String.isNotBlank(acc.Ultimate_Parent_Id__c)){
                String ultimateparentid = acc.Ultimate_Parent_Id__c;
                String ult = ultimateparentid.substring(0,15);
                ultimateParentIds.add(ult);
            }
        }
        // Collect the contacts associated with each ultimate parent
        // Get the user id associated with the contact
        //Test it from VS Code

        String Check;
       
        Map<Id, List<Id>> accountContactMap = new Map<Id, List<Id>>();
        Map<Id, Id> contactUserMap = new Map<Id, Id>();
        Set<Id> contactIds = new Set<Id>();
        for(Account acc: [Select Id, (Select Id, Name from Contacts) from Account where Id IN :ultimateParentIds]){
            List<Id> contacts = new List<Id>();
            accountContactMap.put(acc.Id,contacts);
            for(Contact con : acc.Contacts){
                contacts.add(con.Id);
                contactIds.add(con.Id);
           }
        }
       
        for(User u: [Select Id, Contact.Id from User where Contact.Id IN :contactIds]){
            contactUserMap.put(u.Contact.Id, u.Id);
        }
        // Create a list of AccountShares to be updated
        List<AccountShare> accountShares = new List<AccountShare>();
       
        // Loop over the particular accounts with ultimate parent ID
        for(Account acc: [SELECT Id, Name, Ultimate_Parent_Id__c FROM Account WHERE Ultimate_Parent_Id__c IN :ultimateParentIds])  {
            for(Id contactId : accountContactMap.get(acc.Ultimate_Parent_Id__c)){
                Id userId = contactUserMap.get(contactId);
                if(String.isNotBlank(userId)){
                    AccountShare accountRecord = new AccountShare();
                    accountRecord.AccountId = acc.Id;
                    accountRecord.UserOrGroupId = userId;  
                    accountRecord.AccountAccessLevel = 'Edit';
                    accountRecord.OpportunityAccessLevel = 'None';
                    accountRecord.ContactAccessLevel = 'Read';
                    accountRecord.RowCause = Schema.AccountShare.RowCause.Manual;
                    accountShares.add(accountRecord);  
                }
            }
        }
        //   Created a new AccountShare for each account
        // If there are more multiple accounts, insert account
        if(accountShares.size()>0){
            insert accountShares;
        }
    }

}