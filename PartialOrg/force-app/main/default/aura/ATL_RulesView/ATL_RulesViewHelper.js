({
	getRule : function(component, event, helper) {
        var recordId = component.get("v.recordId");
        var action = component.get("c.getRule");

        action.setParams({
            "ruleId": recordId
        });

        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                component.set("v.rule", response.getReturnValue());
            } else {
                console.error('Error retrieving rule: ' + JSON.stringify(response.getError()));
            }
        });

        $A.enqueueAction(action);
    },
    
    getAccountCriteria : function(component, event, helper) {
        var recordId = component.get("v.recordId");
        var action = component.get("c.getAccountCriteria");

        action.setParams({
            "ruleId": recordId
        });

        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                component.set("v.accountruleCriterias", response.getReturnValue());
            } else {
                console.error('Error retrieving rule: ' + JSON.stringify(response.getError()));
            }
        });

        $A.enqueueAction(action);
    },
    
    getAddressCriteria : function(component, event, helper) {
        var recordId = component.get("v.recordId");
        var action = component.get("c.getAddressCriteria");

        action.setParams({
            "ruleId": recordId
        });

        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                component.set("v.addressruleCriterias", response.getReturnValue());
            } else {
                console.error('Error retrieving rule: ' + JSON.stringify(response.getError()));
            }
        });

        $A.enqueueAction(action);
    }
})