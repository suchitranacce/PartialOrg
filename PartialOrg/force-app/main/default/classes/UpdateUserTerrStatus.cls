public class UpdateUserTerrStatus {
    
     @future
    public static void UpdStatus (list<ID> ProcID, list<ID> UnProcID,list<ID> DisProcID ){
       list<User2Terr__c> UserTerrlist = new list<User2Terr__c>();
       
        system.debug('ProcId Ids : ' + ProcID);
        system.debug('UnProcId Ids : ' + UnProcID);
        
        if(ProcID.size() > 0){
        for (User2Terr__c Assoc: [SELECT id,Name,Status__c,Error__c FROM User2Terr__c where Id IN :ProcID]){
            Assoc.Status__c =  'Processed';
            UserTerrlist.add(Assoc);
        }
        }
         if(UnProcID.size() > 0){
			for (User2Terr__c Assoc1: [SELECT id,Name,Status__c,Error__c FROM User2Terr__c where Id IN :UnProcID]){
            Assoc1.Status__c =  'Unprocessed';
            Assoc1.Error__c =  'Territory Does not exist';
            UserTerrlist.add(Assoc1);
        }
         }
        
        if(DisProcID.size() > 0){
        for (User2Terr__c Assoc: [SELECT id,Name,Status__c,Error__c,EndDate__c,Associate__c FROM User2Terr__c where Id IN :DisProcID]){
            if( Assoc.Associate__c= true)
                Assoc.Associate__c = false;                
            Assoc.Status__c =  'Disassociated';
            Assoc.EndDate__c = system.today();            
            UserTerrlist.add(Assoc);
        }
        }
			system.debug('UserTerr Rec Update : ' + UserTerrlist);
        
        
    if(!UserTerrlist.isEmpty()){
            try{
                update UserTerrlist;
            }catch(exception e){
                system.debug('error PS: '+ e.getMessage());
            }
    }
    }

}