public with sharing class TerritoryList01 {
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
    
    @AuraEnabled
    public static list<accountLocationWrapper> getLocation(String Territoryassigned){
        list<accountLocationWrapper> lstALW = new list<accountLocationWrapper>();
        
        
        /*Query accounts records with billing address information */
        string accId;
        for(ObjectTerritory2Association acc1 : [SELECT ObjectId, TYPEOF Object WHEN Account THEN Name END FROM ObjectTerritory2Association WHERE Territory2.Name = :Territoryassigned limit 7]){
            accId = acc1.ObjectId;
            string oldzip;
            string newzip;
            for(Geo_Specialty_Terr__c terrname : [SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where Terr_Name__c = :Territoryassigned]){
                newzip = terrname.Zip__c;
                if(newzip != oldzip){
                    for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                        if(can.ZipCode__c.isNumeric()){
                            if((can.ZipCode__c == terrname.Zip__c) || (Integer.valueof(can.ZipCode__c) >= terrname.zip_from__c && Integer.valueof(can.ZipCode__c) <= terrname.zip_to__c)){
                                // first create "locationDetailWrapper" instance and set appropriate values
                                locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                oLocationWrap.Street = can.Name;
                                oLocationWrap.PostalCode = can.ZipCode__c;
                                //oLocationWrap.City = can.City_vod__c;
                                //oLocationWrap.State = can.State_vod__c;
                                //oLocationWrap.Country = can.Country_vod__c;
                                // create "accountLocationWrapper" instance, set values and add to final list.
                                accountLocationWrapper oWrapper = new accountLocationWrapper();
                                oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                oWrapper.title = can.Account__r.name;
                                oWrapper.location = oLocationWrap;
                                lstALW.add(oWrapper);
                            }
                        }
                        else{
                            if((can.ZipCode__c == terrname.Zip__c)){
                                // first create "locationDetailWrapper" instance and set appropriate values
                                locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                oLocationWrap.Street = can.Name;
                                oLocationWrap.PostalCode = can.ZipCode__c;
                                //oLocationWrap.City = can.City_vod__c;
                                //oLocationWrap.State = can.State_vod__c;
                                //oLocationWrap.Country = can.Country_vod__c;
                                // create "accountLocationWrapper" instance, set values and add to final list.
                                accountLocationWrapper oWrapper = new accountLocationWrapper();
                                oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                oWrapper.title = can.Account__r.name;
                                //oWrapper.type = 'Polygon';
                                oWrapper.location = oLocationWrap;
                                lstALW.add(oWrapper);
                            }   
                        }
                    }
                }
                oldzip = terrname.Zip__c;
            }
        }
        // retrun the "Wrapper" list
        
        return lstALW;
    }
    
    @AuraEnabled public static shapeDetailWrapper getShape(){
        shapelocationDetailWrapper locationreturnData = new shapelocationDetailWrapper();
        locationreturnData.Country = 'USA';
        shapeDetailWrapper returnData = new shapeDetailWrapper();
        returnData.type = 'Circle';
        returnData.strokeColor = 'black';
        returnData.strokeOpacity = 0.45;
        returnData.strokeWeight = 2;
        returnData.fillColor = 'orange';
        returnData.fillOpacity = 0.5;
        returnData.location = locationreturnData;
        returnData.radius = 200;
                    
        
        return returnData;
    }
    
    /*wrapper class*/
    public class wrapper{
        @AuraEnabled public List<accountLocationWrapper> account{get;set;}
        @AuraEnabled public shapeDetailWrapper shape{get;set;}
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
    
    /* sub wrapper class to store location details for "accountLocationWrapper" shape property.*/
    public class shapeDetailWrapper{
        @AuraEnabled public string type{get;set;}
        @AuraEnabled public integer radius{get;set;}
        @AuraEnabled public string strokeColor{get;set;}
        @AuraEnabled public double strokeOpacity{get;set;}
        @AuraEnabled public integer strokeWeight{get;set;}
        @AuraEnabled public string fillColor{get;set;}
        @AuraEnabled public double fillOpacity{get;set;}
        @AuraEnabled public shapelocationDetailWrapper location{get;set;}
    }
    
    /* sub wrapper class to store location details for "shapeDetailWrapper" location property.*/
    public class shapelocationDetailWrapper{
        @AuraEnabled public string Country{get;set;}
    }
}