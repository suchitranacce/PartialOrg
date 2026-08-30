public class CheckTerritoryList {
       @Auraenabled
    public static List<Territory2> getTerritory() {
        return ([Select Id, Name from Territory2]);
    }
    
    @Auraenabled
    public static integer accountsize(string Territoryassigned) {
        List<ObjectTerritory2Association> accsize = [SELECT ObjectId, TYPEOF Object WHEN Account THEN Name END FROM ObjectTerritory2Association WHERE Territory2.Name = :Territoryassigned];
        integer accno = accsize.size();
        system.debug(accno);
        return accno;
        
    }
    
    @Auraenabled
    public static integer Usersize(string Territoryassigned) {
        List<UserTerritory2Association> usersize = [SELECT Id FROM UserTerritory2Association WHERE Territory2.Name = :Territoryassigned];
        integer userno = usersize.size();
        system.debug(userno);
        return userno;
        
    }
    
    @AuraEnabled public static List<AccountUsersize> getsize(List<string> TerritoryassignedList){
        List<AccountUsersize> returnDataList = new List<AccountUsersize>();
        for(string Territoryassigned :TerritoryassignedList){
            Integer varFromaccountsize = accountsize(Territoryassigned);
            Integer varFromUsersize = Usersize(Territoryassigned);
            AccountUsersize returnData = new AccountUsersize();
            returnData.Territory = Territoryassigned;
            returnData.Accountsize = varFromaccountsize;
            returnData.Usersize = varFromUsersize;
            returnDataList.add(returnData);
        }
        system.debug(returnDataList);
        return returnDataList;
    }
    
     public class AccountUsersize{
        @AuraEnabled public string Territory{get;set;}
        @AuraEnabled public Integer Accountsize{get;set;}
        @AuraEnabled public Integer Usersize{get;set;}
    }

}