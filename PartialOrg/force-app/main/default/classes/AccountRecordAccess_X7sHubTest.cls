@istest public class AccountRecordAccess_X7sHubTest {
   @isTest static void AccountRecordAccess_X7sHubTestMethod() {
   List<Account> AccLst = new List<Account>();

       //Creating test data

        Account Acc= new Account(Name='Test Account');
        insert Acc;
        
        Account Acc1= new Account(Name='Test SubAccount1',  Ultimate_Parent_Id__c=Acc.id);
        insert Acc1;
        
        Account Acc2= new Account(Name='Test SubAccount2',Ultimate_Parent_Id__c=Acc.id);
        insert Acc2;
        
        Contact Con= new Contact(FirstName='Test', LastName=' Contact1', AccountId=Acc1.id);
        insert Con;
        
        AccLst.add(Acc1); 

        //Testing the apex class        

         Test.startTest();
            AccountRecordAccess_X7sHub.shareRecords(AccLst);
         Test.stopTest();
   
    
        AccountShare Check = [SELECT AccountId,ContactAccessLevel,RowCause,AccountAccessLevel,UserOrGroupId FROM AccountShare where Accountid =: Acc.id];
        User u = [Select Id, Contact.Id from User where Contact.Id =:Con.id];
        System.debug('AccountShare checking' + Check.AccountId);

            System.assertEquals(u.Id, Check.UserOrGroupId);
            System.assertEquals(Acc.id, Check.AccountId);
}
}