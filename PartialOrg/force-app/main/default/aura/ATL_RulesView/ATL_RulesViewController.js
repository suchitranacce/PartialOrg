({
	doInit : function(component, event, helper) {
        helper.getRule(component, event, helper);
        helper.getAccountCriteria(component, event, helper);
        helper.getAddressCriteria(component, event, helper);
    }
})