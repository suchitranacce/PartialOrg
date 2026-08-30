@isTest
public class User2TerritoryAssociationtest {
    
    @isTest static void getListOfUserTest(){
        User2TerritoryAssociation UsrCheck = new User2TerritoryAssociation();
        UsrCheck.getListOfUser();
	}
	
	 @isTest static void getListOfTerritoryTest(){
          User2TerritoryAssociation UsrCheck = new User2TerritoryAssociation();
        UsrCheck.getListOfTerritory();
       // UsrCheck.User2TerritoryAssociation();
	}
    
     @isTest static void createNewUserTest(){
         User ExstUsr = [select id,name from user where name = 'Content Loader'];
         User2TerritoryAssociation UsrCheck = new User2TerritoryAssociation();
         UsrCheck.UsrFrstName = 'TestATL1';
         UsrCheck.UsrLastName = 'CheckATL1';
         UsrCheck.UserEmailId = 'TestATL1CheckATL1@gmail.com';
         UsrCheck.UsrName = 'TestATL1CheckATL1@gmail.com';
         UsrCheck.selectedTerritory = 'California';
         
         UsrCheck.selecteduserId = ExstUsr.id;
         UsrCheck.copyPS = true;
         UsrCheck.copyproductSetup = true;
         UsrCheck.copyUserGroup = true;
         
         UsrCheck.createNewUser();
         UsrCheck.User2TerrAssoc();
         UsrCheck.User2TerrDisAssoc();
            
         
         
     }
	
	}