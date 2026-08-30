public class ATLTerritoryTreeGrid {
    @Auraenabled
    public static integer accountsize(string Territoryassigned) {
        List<ObjectTerritory2Association> accsize = [SELECT ObjectId, TYPEOF Object WHEN Account THEN Name END FROM ObjectTerritory2Association WHERE Territory2.ParentTerritory2.Name =:Territoryassigned 
                                                     or Territory2.ParentTerritory2.ParentTerritory2.Name =:Territoryassigned 
                                                     or Territory2.Name = :Territoryassigned];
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
    
    @Auraenabled public static Map<string,string> territoryColor(){
        Map<string,string> returnColor = new Map<string,string>();
        for(Polygon_Shape__c polygonshape : [select Name,fillColor__c from Polygon_Shape__c]){
            returnColor.put(polygonshape.Name, polygonshape.fillColor__c);
        }
        for(MapIcon__c mapIcon : [select Name,fillColor__c from MapIcon__c]){
            returnColor.put(mapIcon.Name, mapIcon.fillColor__c);
        }
        system.debug(returnColor);
        return returnColor;
    }
    
    
    
    @AuraEnabled public static List<item> TerritoryTree(){
        
        Map<Id, Integer> territoryAccountCounts = new Map<Id, Integer>();
        
        // Aggregate query to count Territory2Association records for each territory
        List<AggregateResult> results = [SELECT Territory2Id, COUNT(ObjectId) FROM ObjectTerritory2Association GROUP BY Territory2Id];
        
        // Populate the map with territory Ids and their associated account counts
        for (AggregateResult result : results) {
            Id territoryId = (Id)result.get('Territory2Id');
            Integer count = (Integer)result.get('expr0');
            territoryAccountCounts.put(territoryId, count);
        }
        
        Map<Id, Integer> territoryUsersCounts = new Map<Id, Integer>();
        
        // Aggregate query to count Territory2Association records for each territory
        List<AggregateResult> results1 = [SELECT Territory2Id,COUNT(UserId) FROM UserTerritory2Association GROUP BY Territory2Id];
        
        // Populate the map with territory Ids and their associated account counts
        for (AggregateResult result1 : results1) {
            Id territoryId = (Id)result1.get('Territory2Id');
            Integer count = (Integer)result1.get('expr0');
            territoryUsersCounts.put(territoryId, count);
        }
        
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
                returndatachild.name = Territoryassignedchild.Id;
                returndatachild.Territory = Territoryassignedchild.Name;
                returndatachild.Accountsize = territoryAccountCounts.get(Territoryassignedchild.Id);
                returndatachild.Usersize = territoryUsersCounts.get(Territoryassignedchild.Id);             
                returndatachilds.add(returndatachild);
            }else{
                item returndatachild = new item();
                returndatachild.name = Territoryassignedchild.Id;
                returndatachild.Territory = Territoryassignedchild.Name;
                returndatachild.Accountsize = territoryAccountCounts.get(Territoryassignedchild.Id);
                returndatachild.Usersize = territoryUsersCounts.get(Territoryassignedchild.Id);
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
            returnData.name = Territoryassigned.Id;
            returnData.Territory = Territoryassigned.Name;
            returnData.Accountsize = territoryAccountCounts.get(Territoryassigned.Id);
            returnData.Usersize = territoryUsersCounts.get(Territoryassigned.Id);
            if(returndatachildMap.containskey(Territoryassigned.Id)){
                returnData.items = returndatachildMap.get(Territoryassigned.Id);
            }
            returnDataList.add(returnData);
        }
        system.debug(returnDataList);
        return returnDataList;
        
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
    
    //Item Wrapper Class
    public class item{
        @AuraEnabled public String name {get; set;}
        
        @AuraEnabled public string Territory{get;set;}
        @AuraEnabled public Integer Accountsize{get;set;}
        @AuraEnabled public Integer Usersize{get;set;}
        @AuraEnabled public List<item> items {get; set;}
        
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
    
    @AuraEnabled
    public static accountDataTableWrapper getLocation(String Territoryassigned,Integer pageNumber){
        list<accountLocationWrapper> lstALW = new list<accountLocationWrapper>();
        
        //Offset for SOQL
        Integer offset = (pageNumber - 1) * 8;
        
        //Total Records
        Integer totalRecords = [Select count() From Address Where Account__c in (SELECT ObjectId FROM ObjectTerritory2Association WHERE Territory2.Name = :Territoryassigned) ];
        Integer recordEnd = 8 * pageNumber;
        
        //Instance of Contact DataTable Wrapper Class
        accountDataTableWrapper objDT =  new accountDataTableWrapper();
        objDT.pageNumber = pageNumber;
        objDT.recordStart = offset + 1;
        objDT.recordEnd = totalRecords >= recordEnd ? recordEnd : totalRecords;
        objDT.totalRecords = totalRecords;
        
        /*Queries*/
        String queryStringC = 'SELECT Name, Terr_Name__c, Zip__c, Specialty__c, Zip_from__c, Zip_to__c FROM Geo_Specialty_Terr__c WHERE Terr_Name__c LIKE \'%' + Territoryassigned + '%\' AND RecordType.Name = \'Geo\'';
        List<Geo_Specialty_Terr__c> RulesC = Database.query(queryStringC);
        
        
        String queryStringA = 'SELECT Name, Terr_Name__c, Zip__c, Specialty__c, Zip_from__c, Zip_to__c FROM Geo_Specialty_Terr__c WHERE Terr_Name__c LIKE \'%' + Territoryassigned + '%\' AND RecordType.Name = \'Geo_Speciality\'';
        List<Geo_Specialty_Terr__c> RulesA = Database.query(queryStringA);
        
        
        string queryStringAdd = 'Select Name,Account__r.name,Account__r.Category__c,Account__r.ParentId,City__c,State__c,ZipCode__c,Country__c From Address Where Account__c in (SELECT ObjectId FROM ObjectTerritory2Association WHERE Territory2.Name LIKE \'%' + Territoryassigned + '%\') limit 8 OFFSET :offset';
        List<Schema.Address> address8 = Database.query(queryStringAdd);
        
        
        /*Query accounts records with billing address information */
        string accId;
        string parentaccId;
        for(Schema.Address  acc1 : address8){
            system.debug('Account: ' + acc1.Account__r.name + '  '+acc1.Account__r.Category__c);
            if(acc1.Account__r.Category__c == 'A'){
                string oldzip;
                string newzip;
                decimal oldzipfrom;
                decimal newzipfrom;
                decimal oldzipto;
                decimal newzipto;
                for(Geo_Specialty_Terr__c terrname : RulesA){
                    if(terrname.Zip__c != null){
                        list<String> lstZipcode = terrname.Zip__c.split(',');
                        for (string zip: lstZipcode){
                            newzip = zip;
                            if(newzip != oldzip){
                                if(acc1.ZipCode__c != null){
                                    if(acc1.ZipCode__c == newzip){
                                        system.debug('Zip: '+acc1.ZipCode__c);
                                        // first create "locationDetailWrapper" instance and set appropriate values
                                        locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                        oLocationWrap.Street = acc1.Name;
                                        oLocationWrap.PostalCode = acc1.ZipCode__c;
                                        //oLocationWrap.City = acc1.City_vod__c;
                                        //oLocationWrap.State = acc1.State_vod__c;
                                        //oLocationWrap.Country = acc1.Country_vod__c;
                                        // create "accountLocationWrapper" instance, set values and add to final list.
                                        accountLocationWrapper oWrapper = new accountLocationWrapper();
                                        oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                        oWrapper.title = acc1.Account__r.name;
                                        oWrapper.location = oLocationWrap;
                                        lstALW.add(oWrapper);
                                    } 
                                }   
                            }
                            oldzip = zip;
                        }
                    }
                    if(terrname.Zip_from__c != null && terrname.Zip_to__c!= null){
                        newzipfrom = terrname.Zip_from__c;
                        newzipto = terrname.Zip_to__c;
                        if(newzipfrom != oldzipfrom && newzipto != oldzipto){
                            if(acc1.ZipCode__c != null){
                                if(Integer.valueof(acc1.ZipCode__c) >= newzipfrom && Integer.valueof(acc1.ZipCode__c) <= newzipto){
                                    system.debug('Zip: '+acc1.ZipCode__c);
                                    // first create "locationDetailWrapper" instance and set appropriate values
                                    locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                    oLocationWrap.Street = acc1.Name;
                                    oLocationWrap.PostalCode = acc1.ZipCode__c;
                                    //oLocationWrap.City = acc1.City_vod__c;
                                    //oLocationWrap.State = acc1.State_vod__c;
                                    //oLocationWrap.Country = acc1.Country_vod__c;
                                    // create "accountLocationWrapper" instance, set values and add to final list.
                                    accountLocationWrapper oWrapper = new accountLocationWrapper();
                                    oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                    oWrapper.title = acc1.Account__r.name;
                                    oWrapper.location = oLocationWrap;
                                    lstALW.add(oWrapper);
                                }
                            } 
                        }
                        oldzipfrom = terrname.Zip_from__c;
                        oldzipto = terrname.Zip_to__c;
                    } 
                }
            }
            
            if(acc1.Account__r.Category__c == 'B'){
                system.debug('Zip: '+acc1.ZipCode__c);
                // first create "locationDetailWrapper" instance and set appropriate values
                locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                oLocationWrap.Street = acc1.Name;
                oLocationWrap.PostalCode = acc1.ZipCode__c;
                //oLocationWrap.City = acc1.City_vod__c;
                //oLocationWrap.State = acc1.State_vod__c;
                //oLocationWrap.Country = acc1.Country_vod__c;
                // create "accountLocationWrapper" instance, set values and add to final list.
                accountLocationWrapper oWrapper = new accountLocationWrapper();
                oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                oWrapper.title = acc1.Account__r.name;
                oWrapper.location = oLocationWrap;
                lstALW.add(oWrapper);
            }
            
            if(acc1.Account__r.Category__c == 'C'){
                string oldzip;
                string newzip;
                decimal oldzipfrom;
                decimal newzipfrom;
                decimal oldzipto;
                decimal newzipto;
                for(Geo_Specialty_Terr__c terrname : RulesC){
                    if(terrname.Zip__c != null){
                        list<String> lstZipcode = terrname.Zip__c.split(',');
                        for (string zip: lstZipcode){
                            newzip = zip;
                            if(newzip != oldzip){
                                if(acc1.ZipCode__c != null){
                                    if(acc1.ZipCode__c == newzip){
                                        system.debug('Zip: '+acc1.ZipCode__c);
                                        // first create "locationDetailWrapper" instance and set appropriate values
                                        locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                        oLocationWrap.Street = acc1.Name;
                                        oLocationWrap.PostalCode = acc1.ZipCode__c;
                                        //oLocationWrap.City = acc1.City_vod__c;
                                        //oLocationWrap.State = acc1.State_vod__c;
                                        //oLocationWrap.Country = acc1.Country_vod__c;
                                        // create "accountLocationWrapper" instance, set values and add to final list.
                                        accountLocationWrapper oWrapper = new accountLocationWrapper();
                                        oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                        oWrapper.title = acc1.Account__r.name;
                                        oWrapper.location = oLocationWrap;
                                        lstALW.add(oWrapper);
                                    } 
                                } 
                            }
                            oldzip = zip;
                        }
                    }
                    if(terrname.Zip_from__c != null && terrname.Zip_to__c!= null){
                        newzipfrom = terrname.Zip_from__c;
                        newzipto = terrname.Zip_to__c;
                        if(newzipfrom != oldzipfrom && newzipto != oldzipto){
                            if(acc1.ZipCode__c != null){
                                if(Integer.valueof(acc1.ZipCode__c) >= newzipfrom && Integer.valueof(acc1.ZipCode__c) <= newzipto){
                                    system.debug('Zip: '+acc1.ZipCode__c);
                                    // first create "locationDetailWrapper" instance and set appropriate values
                                    locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                    oLocationWrap.Street = acc1.Name;
                                    oLocationWrap.PostalCode = acc1.ZipCode__c;
                                    //oLocationWrap.City = acc1.City_vod__c;
                                    //oLocationWrap.State = acc1.State_vod__c;
                                    //oLocationWrap.Country = acc1.Country_vod__c;
                                    // create "accountLocationWrapper" instance, set values and add to final list.
                                    accountLocationWrapper oWrapper = new accountLocationWrapper();
                                    oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                    oWrapper.title = acc1.Account__r.name;
                                    oWrapper.location = oLocationWrap;
                                    lstALW.add(oWrapper);
                                }
                            }  
                        }
                        oldzipfrom = terrname.Zip_from__c;
                        oldzipto = terrname.Zip_to__c;
                    }
                }
            }
            
            if(acc1.Account__r.Category__c == 'D'){
                parentaccId = acc1.Account__r.ParentId;
                Account acc2 = [Select ID, Name, Category__c  From account Where ID = :parentaccId];
                if(acc2.Category__c == 'A'){
                    string oldzip;
                    string newzip;
                    decimal oldzipfrom;
                    decimal newzipfrom;
                    decimal oldzipto;
                    decimal newzipto;
                    for(Geo_Specialty_Terr__c terrname : RulesA){
                        if(terrname.Zip__c != null){
                            list<String> lstZipcode = terrname.Zip__c.split(',');
                            for (string zip: lstZipcode){
                                newzip = zip;
                                if(newzip != oldzip){
                                    if(acc1.ZipCode__c != null){
                                        if(acc1.ZipCode__c == newzip){
                                            system.debug('Zip: '+acc1.ZipCode__c);
                                            // first create "locationDetailWrapper" instance and set appropriate values
                                            locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                            oLocationWrap.Street = acc1.Name;
                                            oLocationWrap.PostalCode = acc1.ZipCode__c;
                                            //oLocationWrap.City = acc1.City_vod__c;
                                            //oLocationWrap.State = acc1.State_vod__c;
                                            //oLocationWrap.Country = acc1.Country_vod__c;
                                            // create "accountLocationWrapper" instance, set values and add to final list.
                                            accountLocationWrapper oWrapper = new accountLocationWrapper();
                                            oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                            oWrapper.title = acc1.Account__r.name;
                                            oWrapper.location = oLocationWrap;
                                            lstALW.add(oWrapper);
                                        } 
                                    }   
                                }
                                oldzip = zip;
                            }
                        }
                        if(terrname.Zip_from__c != null && terrname.Zip_to__c!= null){
                            newzipfrom = terrname.Zip_from__c;
                            newzipto = terrname.Zip_to__c;
                            if(newzipfrom != oldzipfrom && newzipto != oldzipto){
                                if(acc1.ZipCode__c != null){
                                    if(Integer.valueof(acc1.ZipCode__c) >= newzipfrom && Integer.valueof(acc1.ZipCode__c) <= newzipto){
                                        system.debug('Zip: '+acc1.ZipCode__c);
                                        // first create "locationDetailWrapper" instance and set appropriate values
                                        locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                        oLocationWrap.Street = acc1.Name;
                                        oLocationWrap.PostalCode = acc1.ZipCode__c;
                                        //oLocationWrap.City = acc1.City_vod__c;
                                        //oLocationWrap.State = acc1.State_vod__c;
                                        //oLocationWrap.Country = acc1.Country_vod__c;
                                        // create "accountLocationWrapper" instance, set values and add to final list.
                                        accountLocationWrapper oWrapper = new accountLocationWrapper();
                                        oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                        oWrapper.title = acc1.Account__r.name;
                                        oWrapper.location = oLocationWrap;
                                        lstALW.add(oWrapper);
                                    }
                                } 
                            }
                            oldzipfrom = terrname.Zip_from__c;
                            oldzipto = terrname.Zip_to__c;
                        } 
                    }
                }
                if(acc2.Category__c == 'B'){
                    system.debug('Zip: '+acc1.ZipCode__c);
                    // first create "locationDetailWrapper" instance and set appropriate values
                    locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                    oLocationWrap.Street = acc1.Name;
                    oLocationWrap.PostalCode = acc1.ZipCode__c;
                    //oLocationWrap.City = acc1.City_vod__c;
                    //oLocationWrap.State = acc1.State_vod__c;
                    //oLocationWrap.Country = acc1.Country_vod__c;
                    // create "accountLocationWrapper" instance, set values and add to final list.
                    accountLocationWrapper oWrapper = new accountLocationWrapper();
                    oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                    oWrapper.title = acc1.Account__r.name;
                    oWrapper.location = oLocationWrap;
                    lstALW.add(oWrapper);
                }
                if(acc2.Category__c == 'C'){
                    string oldzip;
                    string newzip;
                    decimal oldzipfrom;
                    decimal newzipfrom;
                    decimal oldzipto;
                    decimal newzipto;
                    for(Geo_Specialty_Terr__c terrname : RulesC){
                        if(terrname.Zip__c != null){
                            list<String> lstZipcode = terrname.Zip__c.split(',');
                            for (string zip: lstZipcode){
                                newzip = zip;
                                if(newzip != oldzip){
                                    if(acc1.ZipCode__c != null){
                                        if(acc1.ZipCode__c == newzip){
                                            system.debug('Zip: '+acc1.ZipCode__c);
                                            // first create "locationDetailWrapper" instance and set appropriate values
                                            locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                            oLocationWrap.Street = acc1.Name;
                                            oLocationWrap.PostalCode = acc1.ZipCode__c;
                                            //oLocationWrap.City = acc1.City_vod__c;
                                            //oLocationWrap.State = acc1.State_vod__c;
                                            //oLocationWrap.Country = acc1.Country_vod__c;
                                            // create "accountLocationWrapper" instance, set values and add to final list.
                                            accountLocationWrapper oWrapper = new accountLocationWrapper();
                                            oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                            oWrapper.title = acc1.Account__r.name;
                                            oWrapper.location = oLocationWrap;
                                            lstALW.add(oWrapper);
                                        } 
                                    } 
                                }
                                oldzip = zip;
                            }
                        }
                        if(terrname.Zip_from__c != null && terrname.Zip_to__c!= null){
                            newzipfrom = terrname.Zip_from__c;
                            newzipto = terrname.Zip_to__c;
                            if(newzipfrom != oldzipfrom && newzipto != oldzipto){
                                if(acc1.ZipCode__c != null){
                                    if(Integer.valueof(acc1.ZipCode__c) >= newzipfrom && Integer.valueof(acc1.ZipCode__c) <= newzipto){
                                        system.debug('Zip: '+acc1.ZipCode__c);
                                        // first create "locationDetailWrapper" instance and set appropriate values
                                        locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                        oLocationWrap.Street = acc1.Name;
                                        oLocationWrap.PostalCode = acc1.ZipCode__c;
                                        //oLocationWrap.City = acc1.City_vod__c;
                                        //oLocationWrap.State = acc1.State_vod__c;
                                        //oLocationWrap.Country = acc1.Country_vod__c;
                                        // create "accountLocationWrapper" instance, set values and add to final list.
                                        accountLocationWrapper oWrapper = new accountLocationWrapper();
                                        oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                        oWrapper.title = acc1.Account__r.name;
                                        oWrapper.location = oLocationWrap;
                                        lstALW.add(oWrapper);
                                    }
                                }  
                            }
                            oldzipfrom = terrname.Zip_from__c;
                            oldzipto = terrname.Zip_to__c;
                        }
                    }
                }
            }
            
        }
        // retrun the "Wrapper" list
        system.debug(lstALW);
        objDT.accountList = lstALW;
        return objDT;
    }
    
    
    /* subwrapper class to store required properties for "lightning:map" component' */
    public class accountLocationWrapper{
        @AuraEnabled public string icon{get;set;}
        @AuraEnabled public string title{get;set;}
        //@AuraEnabled public string description{get;set;}
        @AuraEnabled public locationDetailWrapper location{get;set;}
    }
    /* sub wrapper class to store location details for "accountLocationWrapper" location property.*/
    public class locationDetailWrapper{
        @AuraEnabled public string Street{get;set;}
        @AuraEnabled public string PostalCode{get;set;}
        //@AuraEnabled public string City{get;set;}
        //@AuraEnabled public string State{get;set;}
        //@AuraEnabled public string Country{get;set;}
    }
    
    
    
    //Wrapper Class For account DataTable  
    public class accountDataTableWrapper {
        
        @AuraEnabled
        public Integer pageNumber {get;set;}
        @AuraEnabled
        public Integer totalRecords {get;set;}
        @AuraEnabled
        public Integer recordStart {get;set;}
        @AuraEnabled
        public Integer recordEnd {get;set;}
        @AuraEnabled
        public List<accountLocationWrapper> accountList {get;set;}
    }
    
}