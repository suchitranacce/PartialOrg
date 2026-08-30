public with sharing class KTAccountCheck {
     
        public static void accountsByState(String st){
            if(st != null){
           List<Account> accts = [SELECT Id, Name FROM Account WHERE billingState = :st];
     }
    }
      
}