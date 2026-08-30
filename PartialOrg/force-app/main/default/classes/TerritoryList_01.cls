public with sharing class TerritoryList_01 {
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
    
    @AuraEnabled public static shapeWrapper getShape(List<string> TerritoryassignedList){
        List<shapeDetailWrapper> returnList = new List<shapeDetailWrapper>();
        List<shapecustomIconWrapper> returnListIcon = new List<shapecustomIconWrapper>();
        list<Polygon_Shape__c> shapes = [select name,type__c,City__c,Country__c,fillColor__c,fillOpacity__c,strokeColor__c,strokeOpacity__c,strokeWeight__c,(select lat__c,lng__c from Paths__r order by Order__c) from Polygon_Shape__c where name in :TerritoryassignedList];
        
        
        for(Polygon_Shape__c shape:shapes){
            List<shapePathsDetailWrapper> pathList = new List<shapePathsDetailWrapper>();
            for(Paths__c path:shape.Paths__r){
                shapePathsDetailWrapper path5 = new shapePathsDetailWrapper();
                path5.lat = path.lat__c;
                path5.lng = path.lng__c;
                pathList.add(path5);
            }
            shapelocationDetailWrapper locationreturnData = new shapelocationDetailWrapper();
            locationreturnData.Country = shape.Country__c;
            locationreturnData.City = shape.City__c;
            
            shapeDetailWrapper returnData = new shapeDetailWrapper();
            returnData.type = shape.type__c;
            returnData.strokeColor = shape.strokeColor__c;
            returnData.strokeOpacity = shape.strokeOpacity__c;
            returnData.strokeWeight = shape.strokeWeight__c;
            returnData.fillOpacity = shape.fillOpacity__c;
            returnData.fillColor = shape.fillColor__c;
            returnData.location = locationreturnData;
            returnData.paths = pathList;
            returnList.add(returnData);
        }
        
        list<MapIcon__c> MapIcons = [select Name,City__c,Country__c,fillColor__c,fillOpacity__c,path__c,scale__c,strokeWeight__c,x__c,y__c from MapIcon__c where name in :TerritoryassignedList];
        for(MapIcon__c mapIcon:MapIcons){
            shapelocationDetailWrapper locationreturnData = new shapelocationDetailWrapper();
            locationreturnData.Country = mapIcon.Country__c;
            locationreturnData.City = mapIcon.City__c;
            
            shapeanchorDetailWrapper anchorreturnData = new shapeanchorDetailWrapper();
            anchorreturnData.x = mapIcon.x__c;
            anchorreturnData.y = mapIcon.y__c;
            
            shapemapIconDetailWrapper IconreturnData = new shapemapIconDetailWrapper();
            IconreturnData.path = mapIcon.path__c;
            IconreturnData.fillColor = mapIcon.fillColor__c;
            IconreturnData.fillOpacity = mapIcon.fillOpacity__c;
            IconreturnData.strokeWeight = mapIcon.strokeWeight__c;
            IconreturnData.scale = mapIcon.scale__c;
            IconreturnData.anchor = anchorreturnData;
            
            shapecustomIconWrapper returnData = new shapecustomIconWrapper();
            returnData.location = locationreturnData;
            returnData.mapIcon = IconreturnData;
            returnListIcon.add(returnData);
        }
        
        
        shapeWrapper returnMap = new shapeWrapper();
        returnMap.mapMarker1 = returnList;
        returnMap.mapMarker2 = returnListIcon;
        return returnMap;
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
    
    /* wrapper class to details for "MapMarkers" shape property.*/
    public class shapeWrapper{
        @Auraenabled public List<shapeDetailWrapper> mapMarker1{get;set;}
        @Auraenabled public List<shapecustomIconWrapper> mapMarker2{get;set;}
    }
    
    /* wrapper class to store location details for "shapeDetailWrapper" shape property.*/
    public class shapeDetailWrapper{
        @AuraEnabled public string type{get;set;}
        @AuraEnabled public List<shapePathsDetailWrapper> paths{get;set;}
        @AuraEnabled public string strokeColor{get;set;}
        @AuraEnabled public Double strokeOpacity{get;set;}
        @AuraEnabled public Double strokeWeight{get;set;}
        @AuraEnabled public string fillColor{get;set;}
        @AuraEnabled public Double fillOpacity{get;set;}
        @AuraEnabled public shapelocationDetailWrapper location{get;set;}
    }
    
    /* wrapper class to store location details for "shapecustomIconWrapper" shape property.*/
    public class shapecustomIconWrapper{
        @AuraEnabled public shapelocationDetailWrapper location{get;set;}
        @AuraEnabled public shapemapIconDetailWrapper mapIcon{get;set;}
    }
    
    /* sub wrapper class to store location details for "shapeDetailWrapper" and "shapecustomIconWrapper" location property.*/
    public class shapelocationDetailWrapper{
        @AuraEnabled public string Country{get;set;}
        @AuraEnabled public string City{get;set;}
        
    }
    
    /* sub wrapper class to store location details for "shapeDetailWrapper" Paths property.*/
    public class shapePathsDetailWrapper{
        @AuraEnabled public Double lat{get;set;}
        @AuraEnabled public Double lng{get;set;}
    }
    
    /* sub wrapper class to store location details for "shapecustomIconWrapper" mapIcon property.*/
    public class shapemapIconDetailWrapper{
        @AuraEnabled public string path{get;set;}
        @AuraEnabled public string fillColor{get;set;}
        @AuraEnabled public Double fillOpacity{get;set;}
        @AuraEnabled public Double strokeWeight{get;set;}
        @AuraEnabled public Double scale{get;set;}
        @AuraEnabled public shapeanchorDetailWrapper anchor{get;set;}
    }
    
    /* sub wrapper class to store location details for "shapeIconDetailWrapper" anchor property.*/
    public class shapeanchorDetailWrapper{
        @AuraEnabled public Double x{get;set;}
        @AuraEnabled public Double y{get;set;}
    }
    
    public class AccountUsersize{
        @AuraEnabled public string Territory{get;set;}
        @AuraEnabled public Integer Accountsize{get;set;}
        @AuraEnabled public Integer Usersize{get;set;}
    }
}