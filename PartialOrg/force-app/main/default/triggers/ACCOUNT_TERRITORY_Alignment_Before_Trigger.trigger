trigger ACCOUNT_TERRITORY_Alignment_Before_Trigger on Account_Territory_Alignment__c (before insert, before update) {

// System.debug ('ACCOUNT_TERRITORY_Alignment_BEFORE_TRIGGER starts');
    for (Integer i = 0 ;  i < Trigger.new.size(); i++) {
        if (Trigger.new[i].External_ID__c == null || Trigger.new[i].External_ID__c.length() == 0)
           Trigger.new[i].External_ID__c =Trigger.new[i].Account__c;
  
        //System.debug ('Territory List Before processing ' + Trigger.new[i].Territory_List__c);
        String territory = Trigger.new[i].Territory_List__c;
        String addedTerListExistedInTerVod ='';
        if(territory!=null && territory.Length() > 0) {
            String[] territories = territory.split(',');
            if(territories[0].startsWith(';')==false) {
                territory = ';';
                addedTerListExistedInTerVod =';';
            } else {
                territory = '';
                addedTerListExistedInTerVod = '';
            }
            for(Integer j=0;j<territories.size();j++)  {
                if(territories[j].Length()==0)
                    continue;
                territory = territory + territories[j].trim();
                if(territories[0].endsWith(';')==false)
                territory = territory + ';';
            }
            if (Trigger.new[i].Territory_To_Add__c != null) {
                String [] terrAddSplit = Trigger.new[i].Territory_To_Add__c.split(';');
                for (String myAddTerr :terrAddSplit) {
                    if ('' == myAddTerr)
                        continue;
                    String terrval = ';'+myAddTerr+';';
                    Integer loc = territory.indexOf(terrval);
                    if (loc == -1) {
                        //System.debug ('Add to Territory' + myAddTerr);
                        territory += myAddTerr+';';
                    }else {
                        addedTerListExistedInTerVod += myAddTerr+';';
                    }
                }
                Trigger.new[i].Territory_To_Add__c  = null;
            }
            if (Trigger.new[i].Territory_To_Drop__c != null) {
                String [] terrDropSplit = Trigger.new[i].Territory_To_Drop__c.split(';');
                for (String myDropTerr :terrDropSplit) {
                    if ('' == myDropTerr)
                        continue;
                    //System.debug ('Territory to Drop ' + myDropTerr);
                    String terrval = ';'+myDropTerr+';';
                    territory = territory.replaceAll(Pattern.quote(terrval),';');
                    if (';'.equals(territory)) {
                        territory = '';
                    }
                }
                Trigger.new[i].Territory_To_Drop__c = null;
            }
            if (';'.equals(addedTerListExistedInTerVod)) {
                addedTerListExistedInTerVod = '';
            }
            Trigger.new[i].Territory_List__c = territory;
            // System.debug('List of Territory Added to the HEADER CLASS: ' + addedTerListExistedInTerVod);
            VOD_ACCOUNT_TO_TERRITORY_HEADER_CLASS.setExistingTerritories(Trigger.new[i].Id, addedTerListExistedInTerVod);
            // System.debug ('Territory List After processing ' + Trigger.new[i].Territory_List__c); 
        } else {
            territory=';';
            addedTerListExistedInTerVod =';';
            if (Trigger.new[i].Territory_To_Add__c != null) {
                String [] terrAddSplit = Trigger.new[i].Territory_To_Add__c.split(';');
                for (String myAddTerr :terrAddSplit) {
                    if ('' == myAddTerr)
                        continue;
                    String terrval = ';'+myAddTerr+';';
                    Integer loc = territory.indexOf(terrval);
                    if (loc == -1) {
                        //System.debug ('Add to Territory' + myAddTerr);
                        territory += myAddTerr+';';
                    }else {
                        addedTerListExistedInTerVod += myAddTerr+';';
                    }
                }
                Trigger.new[i].Territory_To_Add__c  = null;
                if (territory == ';')
                    territory='';
                Trigger.new[i].Territory_List__c = territory;
            }
            if (Trigger.new[i].Territory_To_Drop__c != null) {
                //System.debug ('Territory to Drop ');    
                String [] terrDropSplit = Trigger.new[i].Territory_To_Drop__c.split(';');
                for (String myDropTerr :terrDropSplit) {
                    if ('' == myDropTerr)
                        continue;
                    //System.debug ('Territory to Drop ' + myDropTerr);
                    String terrval = ';'+myDropTerr+';';
                    territory = territory.replaceAll(Pattern.quote(terrval),';');
                    if (';'.equals(territory)) {
                        territory = '';
                    }
                }
                Trigger.new[i].Territory_To_Drop__c = null;
                if (territory == ';')
                    territory='';
                Trigger.new[i].Territory_List__c = territory;
            }
        }
    }
    //System.debug ('ACCOUNT_TERRITORY_Alignment_BEFORE_TRIGGER ends');

}