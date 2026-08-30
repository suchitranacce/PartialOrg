public class CRCRuleExecution {
    
    
    //Declaration
    public List<Rule__c> RuleDetails {set;get;}
    public List<Account> AcctLst = new List<Account>();
    
    
    
    //Access Rules and Process Accounts to assign the territories
    public void Ruleaccess(){
        
        //Rule Execution:
        list<Rule__c> RuleDetails = [SELECT Account_Filter_Logic__c,Account_Hierarchy_Rule__c,Account_Category__c,TerritoryList__c, Address_Filter_Logic__c,End_Date__c,Id,Name,Rule_Type__c,Start_Date__c,Status__c 
                                     FROM Rule__c  where Status__c = 'Active' and End_Date__c >= today];
        if (RuleDetails.size() > 0)
        {
            for(Rule__c Rule1 : RuleDetails){
                
                //For every Rule, Fetch the Account to update category and Territory List
                String RuleType=Rule1.Rule_Type__c;
                String RuleCategory;
                
                if(Rule1.Rule_Type__c == 'Base')
                    RuleCategory=Rule1.Account_Category__c;
                if(Rule1.Rule_Type__c == 'Hierarchy')
                    RuleCategory=Rule1.Account_Hierarchy_Rule__c;   
                
                String RuleTerrList=Rule1.TerritoryList__c;                 
                String Account_filter_logic=Rule1.Account_Filter_Logic__c;
                String Address_filter_Logic=Rule1.Address_Filter_Logic__c;
                
                // call batch class to generate pdf
                ATARuleExecutionBatchNew ATARuleExec = new ATARuleExecutionBatchNew(RuleType,RuleCategory,RuleTerrList,Address_filter_Logic,Account_filter_logic);
                Database.executeBatch(ATARuleExec,2000);
            }
        }
        
    }
}