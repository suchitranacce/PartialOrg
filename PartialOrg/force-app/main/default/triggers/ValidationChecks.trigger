trigger ValidationChecks on User2Terr__c (before insert, before update) {
    //Varaibles
    String TerrName = '';
    
    
    //Territory List
    List<Territory2> TerritoryPresent = [select Name from Territory2];
    List<String> toAppendTerr = new List<String>();
    for(Territory2 terr:TerritoryPresent){
        toAppendTerr.add(terr.name);
    }
    
    
    for(User2Terr__c UST:trigger.new){
        TerrName = UST.TerritoryName__c;
        
        if(!toAppendTerr.contains(TerrName)){
            UST.TerritoryName__c.adderror('This territory Name is not present in Territory Hierarchy');
        }
    }
}