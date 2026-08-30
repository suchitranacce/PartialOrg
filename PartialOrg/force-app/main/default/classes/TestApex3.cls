public with sharing class TestApex3 {
    public static void TestApexUpdAccount() {

       
                list<Account> UpdAcclst = new list<Account>();
                Account UpdAcc = [select id,name,Rating from Account where name='Test Opp'];
                UpdAcc.Rating = 'Cold';
                UpdAcclst.add(UpdAcc);
        
                if (UpdAcclst.size() > 0){
                    update UpdAcclst;
                }
        
       
    }
}