public with sharing class TerritoryList02 {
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
    public static shapeDetailWrapper getLocation(String Territoryassigned){
        //list<wrapper> listadd = new list<wrapper>();
        //list<accountLocationWrapper> lstALW = new list<accountLocationWrapper>();
        shapeDetailWrapper oshapeWrap = new shapeDetailWrapper();
        if(Territoryassigned == 'East_onco'){
            //wrapper adddetails = new wrapper();
            shapelocationDetailWrapper oshapeLocationWrap = new shapelocationDetailWrapper();
            oshapeLocationWrap.Country = 'USA';
            oshapeLocationWrap.City = 'San Francisco';
            oshapeLocationWrap.PostalCode = '94105';
            oshapeLocationWrap.State = 'CA';
            oshapeLocationWrap.Street = '50 Fremont St';
            
            oshapeWrap.type = 'Circle';
            oshapeWrap.radius =  200;
            oshapeWrap.strokeColor = 'Black'; 
            oshapeWrap.strokeOpacity = 0.8;
            oshapeWrap.strokeWeight = 2;
            oshapeWrap.fillColor = 'Yellow'; 
            oshapeWrap.fillOpacity = 0.35;
            oshapeWrap.shapelocation = oshapeLocationWrap;
            //adddetails.shape = oshapeWrap;
            //listadd.add(adddetails);
            //system.debug(listadd);
            
            /*Query accounts records with billing address information */
            /*string accId;
            for(ObjectTerritory2Association acc1 : [SELECT ObjectId, TYPEOF Object WHEN Account THEN Name END FROM ObjectTerritory2Association WHERE Territory2.Name = 'East_onco' limit 7]){
                accId = acc1.ObjectId;
                string oldzip;
                string newzip;
                for(Geo_Specialty_Terr__c terrname : [SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where Terr_Name__c = 'East_onco']){
                    newzip = terrname.Zip__c;
                    if(newzip != oldzip){
                        for(Address_vod__c can : [Select Name,Account_vod__r.name,City_vod__c,State_vod__c,Zip_vod__c,Country_vod__c From Address_vod__c Where Account_vod__c = :accId]){
                            if(can.Zip_vod__c.isNumeric()){
                                if((can.Zip_vod__c == terrname.Zip__c) || (Integer.valueof(can.Zip_vod__c) >= terrname.zip_from__c && Integer.valueof(can.Zip_vod__c) <= terrname.zip_to__c)){
                                    // first create "locationDetailWrapper" instance and set appropriate values
                                    locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                    oLocationWrap.Street = can.Name;
                                    oLocationWrap.PostalCode = can.Zip_vod__c;
                                    //oLocationWrap.City = can.City_vod__c;
                                    //oLocationWrap.State = can.State_vod__c;
                                    //oLocationWrap.Country = can.Country_vod__c;
                                    // create "accountLocationWrapper" instance, set values and add to final list.
                                    accountLocationWrapper oWrapper = new accountLocationWrapper();
                                    oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                    oWrapper.title = can.Account_vod__r.name;
                                    oWrapper.location = oLocationWrap;
                                    lstALW.add(oWrapper);
                                }
                            }
                            else{
                                if((can.Zip_vod__c == terrname.Zip__c)){
                                    // first create "locationDetailWrapper" instance and set appropriate values
                                    locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                    oLocationWrap.Street = can.Name;
                                    oLocationWrap.PostalCode = can.Zip_vod__c;
                                    //oLocationWrap.City = can.City_vod__c;
                                    //oLocationWrap.State = can.State_vod__c;
                                    //oLocationWrap.Country = can.Country_vod__c;
                                    // create "accountLocationWrapper" instance, set values and add to final list.
                                    accountLocationWrapper oWrapper = new accountLocationWrapper();
                                    oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                    oWrapper.title = can.Account_vod__r.name;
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
            adddetails.account = lstALW;
            listadd.add(adddetails); */ 
        }
        //system.debug(listadd);
        
        return oshapeWrap;
    }
    
    /*wrapper class*/
    /*public class wrapper{
        //@AuraEnabled public List<accountLocationWrapper> account{get;set;}
        @AuraEnabled public shapeDetailWrapper shape{get;set;}
    }*/
    
    /* subwrapper class to store required properties for "lightning:map" component' */
   /* public class accountLocationWrapper{
        @AuraEnabled public string icon{get;set;}
        @AuraEnabled public string title{get;set;}
        //@AuraEnabled public string description{get;set;}
        @AuraEnabled public locationDetailWrapper location{get;set;}
    }*/
    /* sub wrapper class to store location details for "accountLocationWrapper" location property.*/
    /*public class locationDetailWrapper{
        @AuraEnabled public string Street{get;set;}
        @AuraEnabled public string PostalCode{get;set;}
        //@AuraEnabled public string City{get;set;}
        //@AuraEnabled public string State{get;set;}
        //@AuraEnabled public string Country{get;set;}
    }*/
    
    /* sub wrapper class to store location details for "accountLocationWrapper" shape property.*/
    public class shapeDetailWrapper{
        @AuraEnabled public string type{get;set;}
        @AuraEnabled public integer radius{get;set;}
        @AuraEnabled public string strokeColor{get;set;}
        @AuraEnabled public double strokeOpacity{get;set;}
        @AuraEnabled public integer strokeWeight{get;set;}
        @AuraEnabled public string fillColor{get;set;}
        @AuraEnabled public double fillOpacity{get;set;}
        @AuraEnabled public shapelocationDetailWrapper shapelocation{get;set;}
    }
    
    /* sub wrapper class to store location details for "shapeDetailWrapper" location property.*/
    public class shapelocationDetailWrapper{
        @AuraEnabled public string Country{get;set;}
        @AuraEnabled public string City{get;set;}
        @AuraEnabled public string PostalCode{get;set;}
        @AuraEnabled public string State{get;set;}
        @AuraEnabled public string Street{get;set;}
    }
}