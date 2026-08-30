trigger OpportunityProbabUpd on Opportunity (before insert) {
    if(trigger.isbefore){
        if(trigger.isinsert){
            OppTriggerHandler.UpdateProbability(trigger.new);
        }
    }

}