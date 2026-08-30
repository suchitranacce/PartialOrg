public class User2TerritoryAssociation {
    
    public List<User2Terr__c> UserTerrDetails {set;get;}
    public Map<String,id> Terrmap = new Map<String,id>();
    public list<UserTerritory2Association> UserTerrlist = new list<UserTerritory2Association>();
    public list<Id> User2TerrAscProcRec = new list<Id>();
    public list<Id> User2TerrDisProcRec = new list<Id>();
    public list<Id> User2TerrUnProcRec = new list<Id>();
    public string UsrFrstName {set;get;}
    public string UsrLastName {set;get;}
    public string UserEmailId {set;get;}
    public string UsrName {set;get;}
    public string selectedTerritory {set;get;}
    
    //This variable hold the id of  user which is selected by enduser from picklist
    public String selecteduserId {set;get;}
    public boolean createNewUser {set;get;}
    public boolean copyPS {set;get;}
    public boolean copyproductSetup {set;get;}
    public boolean copyUserGroup {set;get;}
    public User newUser {set;get;}
    public User selectedUser {set;get;}
    
    //This var hold List of user
    public List<SelectOption> getListOfUser(){
        List<User> Users = [select id ,Username,name,UserRoleId,ProfileId,EmailEncodingKey from user WHERE IsActive = true] ;
        List<SelectOption> UserOptionList = new List<SelectOption>();
        UserOptionList .add(new SelectOption( ' ' ,'---Select---'));
        for(User u : Users ){
            UserOptionList .add(new SelectOption(u.id , u.Name));
        }        
        return UserOptionList ;
    }
    
     //This var hold List of Territories
    public List<SelectOption> getListOfTerritory(){
        List<territory2> Territory = [select id,name from territory2] ;
        List<SelectOption> TerrOptionList = new List<SelectOption>();
        TerrOptionList .add(new SelectOption( ' ' ,'---Select---'));
        for(territory2 Ter : Territory ){
            TerrOptionList .add(new SelectOption(Ter.Name , Ter.Name));
        }        
        return TerrOptionList ;
    }

    public User2TerritoryAssociation(){
		selecteduserId ='';
		createNewUser = true;
        copyPS = false;
        copyproductSetup = false;
        copyUserGroup = false;
        newUser = new user();
    }
    
    public void createNewUser(){
        try{
            // ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,'Please Select the existing User to clone:'+ selecteduserId));
            if(UsrFrstName == '' || UsrFrstName == null)
               ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,'Please provide FirstName to create User'));
            if(UsrLastName == '' || UsrLastName == null)
               ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,'Please provide LastName to create User'));
            if(UserEmailId == '' || UserEmailId == null)
               ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,'Please provide UserEmailId to create User'));
            if(UsrName == '' || UsrName == null)
               ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,'Please provide UserName to create User'));
             if(selecteduserId == '' || selecteduserId == null)
               ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,'Please Select the existing User to clone'));
            
            system.debug('try : '+ UsrFrstName +' '+UserEmailId+' '+UsrName);
            system.debug('try : '+ selecteduserId);
            selectedUser = [SELECT Alias,Email,EmailEncodingKey,FirstName,Id,IsActive,LanguageLocaleKey,LastName,LocaleSidKey,Name,Primary_Territory__c,
                            ProfileId,Profile_Name__c,TimeZoneSidKey,Title,Username,UserRoleId,UserType,User_Type__c FROM User WHERE ID = :selecteduserId];
            newuser.firstName = UsrFrstName;
            newuser.lastName = UsrLastName;
            newUser.Email = UserEmailId;
            newUser.Username = UsrName;
            newuser.Alias = newuser.firstname.substring(0,1)  + newuser.Lastname.substring(0,4);
            newuser.LanguageLocaleKey = selectedUser.LanguageLocaleKey;
            newuser.TimeZoneSidKey = selectedUser.TimeZoneSidKey;
            newuser.LocaleSidKey = selectedUser.LocaleSidKey;
            newuser.EmailEncodingKey = selectedUser.EmailEncodingKey;
            newuser.ProfileId = selectedUser.ProfileId;
            newuser.UserRoleId = selectedUser.UserRoleId;
            newuser.IsActive = true;
            insert newUser;            
            system.debug('New User ID:' + newUser.Id);            
                     
            //Create User Terr Assoc Rec
            User2Terr__c usrTerrAss = new User2Terr__c();
			usrTerrAss.UserId__c = newUser.id;
			usrTerrAss.TerritoryName__c = selectedTerritory;
			usrTerrAss.StartDate__c = system.today();
            usrTerrAss.EndDate__c = system.today()+365;
			usrTerrAss.Associate__c = true;
            usrTerrAss.Status__c='Pending';
			insert usrTerrAss;
            
             //ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM,'Please Select the existing User to clone3:'+ usrTerrAss.Id));
            
            if(copyPS)
                assignPS(newUser.id,selectedUser.Id);
            if(copyproductSetup)
              //  InsertUserOnBoardingMySetup.insertmySetup(newUser.id,selectedUser.Id);
            if(copyUserGroup)
                assignUserGroup(newUser.id,selectedUser.Id);
        }catch(exception e){
            system.debug('error create user: '+ e.getMessage());
        }
    }
    
    public void assignPS(ID newUserID, ID oldUserID){
        List<PermissionSetAssignment> pSList = [SELECT AssigneeId,ExpirationDate,Id,IsActive,PermissionSetGroupId,PermissionSetId 
                                                FROM PermissionSetAssignment where AssigneeID = :oldUserID];
        
        List<PermissionSetAssignment> pSListToInsert = new List<PermissionSetAssignment>();
        PermissionSetAssignment toAdd;
        for(PermissionSetAssignment ps : [SELECT AssigneeId,ExpirationDate,Id,IsActive,PermissionSetGroupId,PermissionSetId 
                                                FROM PermissionSetAssignment where AssigneeID = :oldUserID  and permissionset.IsOwnedByProfile = false]){
            toAdd =  new PermissionSetAssignment();
			toAdd.AssigneeId = newUserID;
			toAdd.ExpirationDate = ps.ExpirationDate;			
			toAdd.PermissionSetGroupId = ps.PermissionSetGroupId;
			toAdd.PermissionSetId = ps.PermissionSetId;
			pSListToInsert.add(toAdd);
			system.debug('PS Added : ' + toAdd.PermissionSetId);
        }
        if(!pSListToInsert.isEmpty())
            try{
                insert pSListToInsert;
            }catch(exception e){
                system.debug('error PS: '+ e.getMessage());
            }
    }    
    
     public void assignUserGroup(ID newUserID, ID oldUserID){
        List<GroupMember> GrpListToInsert = new List<GroupMember>();
        GroupMember toAdd;
        for(GroupMember Grp : [select id,UserOrGroupId,GroupId from GroupMember where UserOrGroupId = :oldUserID]){
            toAdd =  new GroupMember();
			toAdd.UserOrGroupId = newUserID;
			toAdd.GroupId = Grp.GroupId;			
			GrpListToInsert.add(toAdd);
			system.debug('Grp Added : ' + toAdd.GroupId);
        }
        if(!GrpListToInsert.isEmpty())
            try{
                insert GrpListToInsert;
            }catch(exception e){
                system.debug('error Grp: '+ e.getMessage());
            }
    }  
    
     public void UserTerrAssoc(){
        UserTerrDetails = [SELECT Name,UserId__c,TerritoryName__c,StartDate__c,EndDate__c,Associate__c,Status__c,Error__c FROM User2Terr__c order by lastmodifieddate desc limit 100];
        
    }  

public void User2TerrAssoc(){
    
    //Map Territory name and id    
        for(Territory2 terr :[SELECT Id,Name FROM Territory2])
        {
          Terrmap.put(terr.Name,terr.Id);
         }
     system.debug('Terr Map:' + Terrmap);
   
    //Fetch User territory mapping request records and insert association record
    //list<UserTerritory2Association> UserTerrlist = new list<UserTerritory2Association>();
    //list<Id> User2TerrProcRec = new list<Id>();
    //list<Id> User2TerrUnProcRec = new list<Id>();
    
    list<User2Terr__c> AssRec = [SELECT id,Name,TerritoryName__c,UserId__c,StartDate__c,EndDate__c,Status__c,Associate__c,Error__c FROM User2Terr__c where StartDate__c !=null and EndDate__c > today and Status__c = 'Pending' and Associate__c = true];
    if(AssRec.size() > 0){
    for (User2Terr__c Assoc: AssRec)
        {
            id TerrId = Terrmap.get(Assoc.TerritoryName__c);
            system.debug('AssRec:'+Assoc);
             system.debug('TerrId:'+TerrId);
            
            if (TerrId  != null){
                system.debug('TerrId after if:'+TerrId);
           // UserTerrlist.add(new UserTerritory2Association(Territory2Id= TerrId, UserId= Assoc.UserId__c));
           UserTerritory2Association UsrTerrRec = new UserTerritory2Association();
                UsrTerrRec.Territory2Id = TerrId;
                UsrTerrRec.UserId = Assoc.UserId__c;
            UserTerrlist.add(UsrTerrRec);
            User2TerrAscProcRec.add(Assoc.Id);
          }   
            else{
                User2TerrUnProcRec.add(Assoc.Id);
               }
          }
        
         system.debug('Inserted rec bef:'+UserTerrlist);
        system.debug('Processed rec Id:'+User2TerrAscProcRec);
        system.debug('UnProcessed rec Id:'+User2TerrUnProcRec);
               
        
        if(!UserTerrlist.isEmpty()){
            try{
                system.debug('User2Terr to insert : '+ UserTerrlist);
                insert(UserTerrlist); 
            }catch(exception e){
                system.debug('error ATL'+ e.getMessage());
                ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,e.getMessage()));
           }
            
        }
        
        //update status as Processes or Unprocessed in custom object
        if(User2TerrAscProcRec.size() > 0 ||User2TerrUnProcRec.size() > 0){
         UpdateUserTerrStatus.UpdStatus(User2TerrAscProcRec,User2TerrUnProcRec,User2TerrDisProcRec);
         ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, User2TerrAscProcRec.size() + ' Records Processed' + ' and ' + User2TerrUnProcRec.size() +  ' Records UnProcessed.' + ' Thank you!'));
        }
        else
            ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'No Records were found to process.' + 'Thank you!'));
    }
    else
            ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'No Records were found to process.' + 'Thank you!'));
    
}//End of Association method
    
   public void User2TerrDisAssoc(){ 
       
       //Map Territory name and id    
        for(Territory2 terr :[SELECT Id,Name FROM Territory2])
        {
          Terrmap.put(terr.Name,terr.Id);
         }
     system.debug('Terr MapD:' + Terrmap);
   
    //Fetch User territory Disassociation request record
    Map<id,id> UserTerrId = new Map<id,id>();
    list<UserTerritory2Association> UserTerrRec = new list<UserTerritory2Association>();
       
    list<User2Terr__c> DisAssRec = [SELECT id,Name,TerritoryName__c,UserId__c,StartDate__c,EndDate__c,Status__c,Associate__c,Error__c FROM User2Terr__c where (StartDate__c !=null and EndDate__c <= today and status__c='Processed') or (Associate__c = false and status__c !='Disassociated' )];
    if(DisAssRec.size() > 0){
    for (User2Terr__c DisAssoc: DisAssRec)
        {
            id TerrId = Terrmap.get(DisAssoc.TerritoryName__c);
            UserTerrId.put(TerrId,DisAssoc.UserId__c);
            UserTerritory2Association sRec = [select id from UserTerritory2Association where Territory2Id =:TerrId and UserId = :DisAssoc.UserId__c];
             UserTerrRec.add(sRec);
            User2TerrDisProcRec.add(DisAssoc.id);
        } 
   
      
          system.debug('Diss Rec Details:' + UserTerrId);
        system.debug('Diss Rec Terr Details:' + UserTerrId.keySet());
        system.debug('Diss Rec User Details:' + UserTerrId.values());
          system.debug('Disc Rec Fteched:' +UserTerrRec);
       
       if(!UserTerrRec.isEmpty()){
            try{
                system.debug('User2Terr to insert : '+ UserTerrRec);
                Delete(UserTerrRec); 
            }catch(exception e){
                system.debug('error ATL'+ e.getMessage());
                ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.ERROR,e.getMessage()));
           }
            
        }
       
       //update status as Processed in custom object
        if(User2TerrDisProcRec.size() > 0 ){
         UpdateUserTerrStatus.UpdStatus(User2TerrAscProcRec,User2TerrUnProcRec,User2TerrDisProcRec);
         ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, User2TerrDisProcRec.size() + ' Records Processed' + ' Thank you!'));
        }
        else
            ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'No Records were found to process.' + 'Thank you!'));
    }
        else
            ApexPages.AddMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'No Records were found to process.' + 'Thank you!'));
       
   }//End of DisAssociation method
      
}