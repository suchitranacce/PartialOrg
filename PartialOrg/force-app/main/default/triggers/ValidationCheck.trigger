trigger ValidationCheck on Geo_Specialty_Terr__c (before insert, before update) {
    //Varaibles
    String specialty = '';
    String TerrName = '';
    Id gstrecgsId = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo_Speciality').getRecordTypeId();
    Id gstrecsId = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Speciality').getRecordTypeId();
    Id gstrecgId = Schema.SObjectType.Geo_Specialty_Terr__c.getRecordTypeInfosByName().get('Geo').getRecordTypeId();
    
    //Territory List
    List<Territory2> TerritoryPresent = [select Name from Territory2];
    List<String> toAppendTerr = new List<String>();
    for(Territory2 terr:TerritoryPresent){
        toAppendTerr.add(terr.name);
    }
    
    //Account Picklist Speciality
    List<String> pickListValuesList= new List<String>();
    Schema.DescribeFieldResult fieldResult = Account.Specialty__c.getDescribe();
    List<Schema.PicklistEntry> ple = fieldResult.getPicklistValues();
    for( Schema.PicklistEntry pickListVal : ple){
        pickListValuesList.add(pickListVal.getLabel());
    }
    
    for(Geo_Specialty_Terr__c GST:trigger.new){
        TerrName = GST.Terr_Name__c;
        //specialty = GST.Specialty__c;
        //list<String> lstspecialty = GST.Specialty__c.split(',');       
        //For Geo Speciality record type
        if(GST.RecordTypeId == gstrecgsId){
            list<String> lstspecialty = GST.Specialty__c.split(',');  
            if(!toAppendTerr.contains(TerrName)){
                GST.Terr_Name__c.adderror('This territory Name is not present in Territory Hierarchy');
            }
            for (string spec: lstspecialty){
                if(!pickListValuesList.contains(spec)){
                    GST.Specialty__c.adderror('Specialty is not present in Account specialty picklist');
                }
            }
        }
        
        //For Speciality record type
        if(GST.RecordTypeId == gstrecsId){
            list<String> lstspecialty = GST.Specialty__c.split(',');  
            if(!toAppendTerr.contains(TerrName)){
                GST.Terr_Name__c.adderror('This territory Name is not present in Territory Hierarchy');
            }
            for (string spec: lstspecialty){
                if(!pickListValuesList.contains(spec)){
                    GST.Specialty__c.adderror('Specialty is not present in Account specialty picklist');
                }
            }
        }
        
        //For Geo  record type
        if(GST.RecordTypeId == gstrecgId){
            if(!toAppendTerr.contains(TerrName)){
                GST.Terr_Name__c.adderror('This territory Name is not present in Territory Hierarchy');
            }
        }
    }
}