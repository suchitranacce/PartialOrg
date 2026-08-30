public with sharing class lightningMapController {
    @AuraEnabled
    public static list<accountLocationWrapper> getLocation(){
        list<accountLocationWrapper> lstALW = new list<accountLocationWrapper>();
        /*Query accounts records with billing address information */
        string accId;
        for(ObjectTerritory2Association acc1 : [SELECT ObjectId, TYPEOF Object WHEN Account THEN Name END FROM ObjectTerritory2Association WHERE Territory2.Name = 'Neurology' limit 10]){
            accId = acc1.ObjectId;
            system.debug('Id: ' + accId);
            string oldzip;
            string newzip;
            decimal oldzipfrom;
            decimal newzipfrom;
            decimal oldzipto;
            decimal newzipto;
            for(Geo_Specialty_Terr__c terrname : [SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where Terr_Name__c = 'Neurology']){
                if(terrname.Zip__c != null){
                    list<String> lstZipcode = terrname.Zip__c.split(',');
                    for (string zip: lstZipcode){
                        newzip = zip;
                        if(newzip != oldzip){
                            for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                                if(can.ZipCode__c != null){
                                    if(can.ZipCode__c.isNumeric()){
                                        if(can.ZipCode__c == newzip){
                                            system.debug('Zip: '+can.ZipCode__c);
                                            // first create "locationDetailWrapper" instance and set appropriate values
                                            locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                            oLocationWrap.Street = can.Name;
                                            oLocationWrap.PostalCode = can.ZipCode__c;
                                            //oLocationWrap.City = can.City__c;
                                            //oLocationWrap.State = can.State_vod__c;
                                            //oLocationWrap.Country = can.Country__c;
                                            // create "accountLocationWrapper" instance, set values and add to final list.
                                            accountLocationWrapper oWrapper = new accountLocationWrapper();
                                            oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                            oWrapper.title = can.Account__r.name;
                                            oWrapper.location = oLocationWrap;
                                            lstALW.add(oWrapper);
                                        }
                                    }
                                    else{
                                        if((can.ZipCode__c == newzip)){
                                            system.debug('Zip: '+can.ZipCode__c);
                                            // first create "locationDetailWrapper" instance and set appropriate values
                                            locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                            oLocationWrap.Street = can.Name;
                                            oLocationWrap.PostalCode = can.ZipCode__c;
                                            //oLocationWrap.City = can.City__c;
                                            //oLocationWrap.State = can.State_vod__c;
                                            //oLocationWrap.Country = can.Country__c;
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
                        }
                        oldzip = zip;
                    }
                }
                if(terrname.Zip_from__c != null && terrname.Zip_to__c!= null){
                    newzipfrom = terrname.Zip_from__c;
                    newzipto = terrname.Zip_to__c;
                    if(newzipfrom != oldzipfrom && newzipto != oldzipto){
                        for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                            if(can.ZipCode__c != null){
                                if(Integer.valueof(can.ZipCode__c) >= newzipfrom && Integer.valueof(can.ZipCode__c) <= newzipto){
                                    system.debug('Zip: '+can.ZipCode__c);
                                    // first create "locationDetailWrapper" instance and set appropriate values
                                    locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                    oLocationWrap.Street = can.Name;
                                    oLocationWrap.PostalCode = can.ZipCode__c;
                                    //oLocationWrap.City = can.City__c;
                                    //oLocationWrap.State = can.State_vod__c;
                                    //oLocationWrap.Country = can.Country__c;
                                    // create "accountLocationWrapper" instance, set values and add to final list.
                                    accountLocationWrapper oWrapper = new accountLocationWrapper();
                                    oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                    oWrapper.title = can.Account__r.name;
                                    oWrapper.location = oLocationWrap;
                                    lstALW.add(oWrapper);
                                }
                            }
                        }
                    }
                    oldzipfrom = terrname.Zip_from__c;
                    oldzipto = terrname.Zip_to__c;
                }
                
            }
        }
        // retrun the "Wrapper" list
        // retrun the "accountLocationWrapper" list
        system.debug(lstALW);
        return lstALW;
    }
    /* wrapper class to store required properties for "lightning:map" component' */
    public class accountLocationWrapper{
        @AuraEnabled public string icon{get;set;}
        @AuraEnabled public string title{get;set;}
        @AuraEnabled public string description{get;set;}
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
    
    @AuraEnabled
    public static list<accountLocationWrapper> getLocation01(){
        list<accountLocationWrapper> lstALW = new list<accountLocationWrapper>();
        /*Query accounts records with billing address information */
        string accId;
        string parentaccId;
        for(Account acc1 : [Select ID, Name, Category__c,ParentId From account Where ID in (SELECT ObjectId FROM ObjectTerritory2Association WHERE Territory2.Name = 'Neurology') limit 10]){
            system.debug('Account: ' + acc1.Name + '  '+acc1.Category__c);
            if(acc1.Category__c == 'A'){
                accId = acc1.ID;
                
                string oldzip;
                string newzip;
                decimal oldzipfrom;
                decimal newzipfrom;
                decimal oldzipto;
                decimal newzipto;
                for(Geo_Specialty_Terr__c terrname : [SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where Terr_Name__c = 'Neurology' and RecordType.Name = 'Geo_Speciality']){
                    if(terrname.Zip__c != null){
                        list<String> lstZipcode = terrname.Zip__c.split(',');
                        for (string zip: lstZipcode){
                            newzip = zip;
                            if(newzip != oldzip){
                                for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                                    if(can.ZipCode__c != null){
                                        if(can.ZipCode__c == newzip){
                                            system.debug('Zip: '+can.ZipCode__c);
                                            // first create "locationDetailWrapper" instance and set appropriate values
                                            locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                            oLocationWrap.Street = can.Name;
                                            oLocationWrap.PostalCode = can.ZipCode__c;
                                            //oLocationWrap.City = can.City__c;
                                            //oLocationWrap.State = can.State_vod__c;
                                            //oLocationWrap.Country = can.Country__c;
                                            // create "accountLocationWrapper" instance, set values and add to final list.
                                            accountLocationWrapper oWrapper = new accountLocationWrapper();
                                            oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                            oWrapper.title = can.Account__r.name;
                                            oWrapper.location = oLocationWrap;
                                            lstALW.add(oWrapper);
                                        } 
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
                            for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                                if(can.ZipCode__c != null){
                                    if(Integer.valueof(can.ZipCode__c) >= newzipfrom && Integer.valueof(can.ZipCode__c) <= newzipto){
                                        system.debug('Zip: '+can.ZipCode__c);
                                        // first create "locationDetailWrapper" instance and set appropriate values
                                        locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                        oLocationWrap.Street = can.Name;
                                        oLocationWrap.PostalCode = can.ZipCode__c;
                                        //oLocationWrap.City = can.City__c;
                                        //oLocationWrap.State = can.State_vod__c;
                                        //oLocationWrap.Country = can.Country__c;
                                        // create "accountLocationWrapper" instance, set values and add to final list.
                                        accountLocationWrapper oWrapper = new accountLocationWrapper();
                                        oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                        oWrapper.title = can.Account__r.name;
                                        oWrapper.location = oLocationWrap;
                                        lstALW.add(oWrapper);
                                    }
                                }
                            }
                        }
                        oldzipfrom = terrname.Zip_from__c;
                        oldzipto = terrname.Zip_to__c;
                    } 
                }
            }
            if(acc1.Category__c == 'B'){
                accId = acc1.ID;
                for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                    system.debug('Zip: '+can.ZipCode__c);
                    // first create "locationDetailWrapper" instance and set appropriate values
                    locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                    oLocationWrap.Street = can.Name;
                    oLocationWrap.PostalCode = can.ZipCode__c;
                    //oLocationWrap.City = can.City__c;
                    //oLocationWrap.State = can.State_vod__c;
                    //oLocationWrap.Country = can.Country__c;
                    // create "accountLocationWrapper" instance, set values and add to final list.
                    accountLocationWrapper oWrapper = new accountLocationWrapper();
                    oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                    oWrapper.title = can.Account__r.name;
                    oWrapper.location = oLocationWrap;
                    lstALW.add(oWrapper);
                }
            }
            if(acc1.Category__c == 'C'){
                accId = acc1.ID;
                string oldzip;
                string newzip;
                decimal oldzipfrom;
                decimal newzipfrom;
                decimal oldzipto;
                decimal newzipto;
                for(Geo_Specialty_Terr__c terrname : [SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where Terr_Name__c = 'Neurology' and RecordType.Name = 'Geo']){
                    if(terrname.Zip__c != null){
                        list<String> lstZipcode = terrname.Zip__c.split(',');
                        for (string zip: lstZipcode){
                            newzip = zip;
                            if(newzip != oldzip){
                                for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                                    if(can.ZipCode__c != null){
                                        if(can.ZipCode__c == newzip){
                                            system.debug('Zip: '+can.ZipCode__c);
                                            // first create "locationDetailWrapper" instance and set appropriate values
                                            locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                            oLocationWrap.Street = can.Name;
                                            oLocationWrap.PostalCode = can.ZipCode__c;
                                            //oLocationWrap.City = can.City__c;
                                            //oLocationWrap.State = can.State_vod__c;
                                            //oLocationWrap.Country = can.Country__c;
                                            // create "accountLocationWrapper" instance, set values and add to final list.
                                            accountLocationWrapper oWrapper = new accountLocationWrapper();
                                            oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                            oWrapper.title = can.Account__r.name;
                                            oWrapper.location = oLocationWrap;
                                            lstALW.add(oWrapper);
                                        } 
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
                            for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                                if(can.ZipCode__c != null){
                                    if(Integer.valueof(can.ZipCode__c) >= newzipfrom && Integer.valueof(can.ZipCode__c) <= newzipto){
                                        system.debug('Zip: '+can.ZipCode__c);
                                        // first create "locationDetailWrapper" instance and set appropriate values
                                        locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                        oLocationWrap.Street = can.Name;
                                        oLocationWrap.PostalCode = can.ZipCode__c;
                                        //oLocationWrap.City = can.City__c;
                                        //oLocationWrap.State = can.State_vod__c;
                                        //oLocationWrap.Country = can.Country__c;
                                        // create "accountLocationWrapper" instance, set values and add to final list.
                                        accountLocationWrapper oWrapper = new accountLocationWrapper();
                                        oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                        oWrapper.title = can.Account__r.name;
                                        oWrapper.location = oLocationWrap;
                                        lstALW.add(oWrapper);
                                    }
                                }
                            }
                        }
                        oldzipfrom = terrname.Zip_from__c;
                        oldzipto = terrname.Zip_to__c;
                    }
                }
            }
            
            if(acc1.Category__c == 'D'){
                parentaccId = acc1.ParentId;
                Account acc2 = [Select ID, Name, Category__c  From account Where ID = :parentaccId];
                if(acc2.Category__c == 'A'){
                    accId = acc2.ID;
                    
                    string oldzip;
                    string newzip;
                    decimal oldzipfrom;
                    decimal newzipfrom;
                    decimal oldzipto;
                    decimal newzipto;
                    for(Geo_Specialty_Terr__c terrname : [SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where Terr_Name__c = 'Neurology' and RecordType.Name = 'Geo_Speciality']){
                        if(terrname.Zip__c != null){
                            list<String> lstZipcode = terrname.Zip__c.split(',');
                            for (string zip: lstZipcode){
                                newzip = zip;
                                if(newzip != oldzip){
                                    for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                                        if(can.ZipCode__c != null){
                                            if(can.ZipCode__c == newzip){
                                                system.debug('Zip: '+can.ZipCode__c);
                                                // first create "locationDetailWrapper" instance and set appropriate values
                                                locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                                oLocationWrap.Street = can.Name;
                                                oLocationWrap.PostalCode = can.ZipCode__c;
                                                //oLocationWrap.City = can.City__c;
                                                //oLocationWrap.State = can.State_vod__c;
                                                //oLocationWrap.Country = can.Country__c;
                                                // create "accountLocationWrapper" instance, set values and add to final list.
                                                accountLocationWrapper oWrapper = new accountLocationWrapper();
                                                oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                                oWrapper.title = can.Account__r.name;
                                                oWrapper.location = oLocationWrap;
                                                lstALW.add(oWrapper);
                                            } 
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
                                for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                                    if(can.ZipCode__c != null){
                                        if(Integer.valueof(can.ZipCode__c) >= newzipfrom && Integer.valueof(can.ZipCode__c) <= newzipto){
                                            system.debug('Zip: '+can.ZipCode__c);
                                            // first create "locationDetailWrapper" instance and set appropriate values
                                            locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                            oLocationWrap.Street = can.Name;
                                            oLocationWrap.PostalCode = can.ZipCode__c;
                                            //oLocationWrap.City = can.City__c;
                                            //oLocationWrap.State = can.State_vod__c;
                                            //oLocationWrap.Country = can.Country__c;
                                            // create "accountLocationWrapper" instance, set values and add to final list.
                                            accountLocationWrapper oWrapper = new accountLocationWrapper();
                                            oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                            oWrapper.title = can.Account__r.name;
                                            oWrapper.location = oLocationWrap;
                                            lstALW.add(oWrapper);
                                        }
                                    }
                                }
                            }
                            oldzipfrom = terrname.Zip_from__c;
                            oldzipto = terrname.Zip_to__c;
                        } 
                    }
                }
                if(acc2.Category__c == 'B'){
                    accId = acc2.ID;
                    for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                        system.debug('Zip: '+can.ZipCode__c);
                        // first create "locationDetailWrapper" instance and set appropriate values
                        locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                        oLocationWrap.Street = can.Name;
                        oLocationWrap.PostalCode = can.ZipCode__c;
                        //oLocationWrap.City = can.City__c;
                        //oLocationWrap.State = can.State_vod__c;
                        //oLocationWrap.Country = can.Country__c;
                        // create "accountLocationWrapper" instance, set values and add to final list.
                        accountLocationWrapper oWrapper = new accountLocationWrapper();
                        oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                        oWrapper.title = can.Account__r.name;
                        oWrapper.location = oLocationWrap;
                        lstALW.add(oWrapper);
                    }
                }
                if(acc2.Category__c == 'C'){
                    accId = acc2.ID;
                    string oldzip;
                    string newzip;
                    decimal oldzipfrom;
                    decimal newzipfrom;
                    decimal oldzipto;
                    decimal newzipto;
                    for(Geo_Specialty_Terr__c terrname : [SELECT Name,Terr_Name__c,Zip__c,Specialty__c,Zip_from__c,Zip_to__c,Country__c FROM Geo_Specialty_Terr__c where Terr_Name__c = 'Neurology' and RecordType.Name = 'Geo']){
                        if(terrname.Zip__c != null){
                            list<String> lstZipcode = terrname.Zip__c.split(',');
                            for (string zip: lstZipcode){
                                newzip = zip;
                                if(newzip != oldzip){
                                    for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                                        if(can.ZipCode__c != null){
                                            if(can.ZipCode__c == newzip){
                                                system.debug('Zip: '+can.ZipCode__c);
                                                // first create "locationDetailWrapper" instance and set appropriate values
                                                locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                                oLocationWrap.Street = can.Name;
                                                oLocationWrap.PostalCode = can.ZipCode__c;
                                                //oLocationWrap.City = can.City__c;
                                                //oLocationWrap.State = can.State_vod__c;
                                                //oLocationWrap.Country = can.Country__c;
                                                // create "accountLocationWrapper" instance, set values and add to final list.
                                                accountLocationWrapper oWrapper = new accountLocationWrapper();
                                                oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                                oWrapper.title = can.Account__r.name;
                                                oWrapper.location = oLocationWrap;
                                                lstALW.add(oWrapper);
                                            } 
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
                                for(Schema.Address can : [Select Name,Account__r.name,City__c,ZipCode__c,Country__c From Address Where Account__c = :accId]){
                                    if(can.ZipCode__c != null){
                                        if(Integer.valueof(can.ZipCode__c) >= newzipfrom && Integer.valueof(can.ZipCode__c) <= newzipto){
                                            system.debug('Zip: '+can.ZipCode__c);
                                            // first create "locationDetailWrapper" instance and set appropriate values
                                            locationDetailWrapper oLocationWrap = new locationDetailWrapper();
                                            oLocationWrap.Street = can.Name;
                                            oLocationWrap.PostalCode = can.ZipCode__c;
                                            //oLocationWrap.City = can.City__c;
                                            //oLocationWrap.State = can.State_vod__c;
                                            //oLocationWrap.Country = can.Country__c;
                                            // create "accountLocationWrapper" instance, set values and add to final list.
                                            accountLocationWrapper oWrapper = new accountLocationWrapper();
                                            oWrapper.icon = 'utility:location'; // https://www.lightningdesignsystem.com/icons/#utility
                                            oWrapper.title = can.Account__r.name;
                                            oWrapper.location = oLocationWrap;
                                            lstALW.add(oWrapper);
                                        }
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
        // retrun the "accountLocationWrapper" list
        system.debug(lstALW);
        return lstALW;
    }
}