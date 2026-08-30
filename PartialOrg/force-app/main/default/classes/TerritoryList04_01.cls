public class TerritoryList04_01 {
    
    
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
        
        /*Query accounts records with billing address information */
        string accId;
        string parentaccId;
        for(Schema.Address  acc1 : [Select Name,Account__r.name,Account__r.Category__c,Account__r.ParentId,City__c,ZipCode__c,Country__c From Address Where Account__c in (SELECT ObjectId FROM ObjectTerritory2Association WHERE Territory2.Name = :Territoryassigned) limit 8 OFFSET :offset]){
            system.debug('Account: ' + acc1.Account__r.name + '  '+acc1.Account__r.Category__c);
            if(acc1.Account__r.Category__c == 'A'){
                string oldzip;
                string newzip;
                decimal oldzipfrom;
                decimal newzipfrom;
                decimal oldzipto;
                decimal newzipto;
                for(Geo_Specialty_Terr__c terrname : [SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where Terr_Name__c = :Territoryassigned and RecordType.Name = 'Geo_Speciality']){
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
                                        //oLocationWrap.City = acc1.City__c;
                                        //oLocationWrap.State = acc1.State_vod__c;
                                        //oLocationWrap.Country = acc1.Country__c;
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
                                    //oLocationWrap.City = acc1.City__c;
                                    //oLocationWrap.State = acc1.State_vod__c;
                                    //oLocationWrap.Country = acc1.Country__c;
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
                //oLocationWrap.City = acc1.City__c;
                //oLocationWrap.State = acc1.State_vod__c;
                //oLocationWrap.Country = acc1.Country__c;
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
                for(Geo_Specialty_Terr__c terrname : [SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where Terr_Name__c = :Territoryassigned and RecordType.Name = 'Geo']){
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
                                        //oLocationWrap.City = acc1.City__c;
                                        //oLocationWrap.State = acc1.State_vod__c;
                                        //oLocationWrap.Country = acc1.Country__c;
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
                                    //oLocationWrap.City = acc1.City__c;
                                    //oLocationWrap.State = acc1.State_vod__c;
                                    //oLocationWrap.Country = acc1.Country__c;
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
                    for(Geo_Specialty_Terr__c terrname : [SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where Terr_Name__c = :Territoryassigned and RecordType.Name = 'Geo_Speciality']){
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
                                            //oLocationWrap.City = acc1.City__c;
                                            //oLocationWrap.State = acc1.State_vod__c;
                                            //oLocationWrap.Country = acc1.Country__c;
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
                                        //oLocationWrap.City = acc1.City__c;
                                        //oLocationWrap.State = acc1.State_vod__c;
                                        //oLocationWrap.Country = acc1.Country__c;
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
                    //oLocationWrap.City = acc1.City__c;
                    //oLocationWrap.State = acc1.State_vod__c;
                    //oLocationWrap.Country = acc1.Country__c;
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
                    for(Geo_Specialty_Terr__c terrname : [SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where Terr_Name__c = :Territoryassigned and RecordType.Name = 'Geo']){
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
                                            //oLocationWrap.City = acc1.City__c;
                                            //oLocationWrap.State = acc1.State_vod__c;
                                            //oLocationWrap.Country = acc1.Country__c;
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
                                        //oLocationWrap.City = acc1.City__c;
                                        //oLocationWrap.State = acc1.State_vod__c;
                                        //oLocationWrap.Country = acc1.Country__c;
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