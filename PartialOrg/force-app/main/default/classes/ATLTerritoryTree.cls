public class ATLTerritoryTree {
    
    @AuraEnabled public static List<item> TerritoryTree(){
        
        Map<id,List<item>> returndatachildMap = new Map<id,List<item>>();
        List<item> returndatachilds = new List<item>();
        
        Id oldParentId;
        Id newParentId;
        for(Territory2 Territoryassignedchild :[Select Id, Name,ParentTerritory2Id from Territory2 where ParentTerritory2Id !=null order by ParentTerritory2Id]){
            newParentId = Territoryassignedchild.ParentTerritory2Id;
            
            if(oldParentId !=null && (!newParentId.equals(oldParentId))){
                returndatachildMap.put(oldParentId,returndatachilds);
                returndatachilds = new List<item>();
                item returndatachild = new item();
                returndatachild.label = Territoryassignedchild.Name; 
                returndatachild.name = Territoryassignedchild.id;             
                returndatachilds.add(returndatachild);
            }else{
                item returndatachild = new item();
                returndatachild.label = Territoryassignedchild.Name; 
                returndatachild.name = Territoryassignedchild.id;
                returndatachilds.add(returndatachild);
            }
            oldParentId = newParentId;
            returndatachildMap.put(oldParentId,returndatachilds);
            
        }
        system.debug(returndatachildMap);
        
        
        for(Id key:returndatachildMap.keyset()){
            List<Item> toLinkchilds = returndatachildMap.get(key);
            for(Item toLinkchild:toLinkchilds){
                if(returndatachildMap.containskey(toLinkchild.name)){
                    toLinkchild.items = returndatachildMap.get(toLinkchild.name);
                }
            }
            
        }
        
        List<item> returnDataList = new List<item>();
        for(Territory2 Territoryassigned :[Select Id, Name,ParentTerritory2Id from Territory2 where ParentTerritory2Id = null order by Name]){
            
            item returnData = new item();
            returnData.label = Territoryassigned.Name;
            returnData.name = Territoryassigned.Id;
            if(returndatachildMap.containskey(Territoryassigned.Id)){
                returnData.items = returndatachildMap.get(Territoryassigned.Id);
            }
            returnDataList.add(returnData);
        }
        return returnDataList;
    }
    
    //Item Wrapper Class
    public class item{
        @AuraEnabled
        public String label {get; set;}
        @AuraEnabled
        public String name {get; set;}
        @AuraEnabled
        public List<item> items {get; set;}
        
    }
    
}