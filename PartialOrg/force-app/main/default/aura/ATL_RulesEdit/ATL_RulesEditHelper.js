({
    accountFields : function(component, event, helper){
        var action = component.get("c.getAccountFields");
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                component.set("v.accountFields", response.getReturnValue());
            }
            // handle the response error
        });
        $A.enqueueAction(action);
    },
    
    addressFields : function(component, event, helper){
        var action = component.get("c.getAddressFields");
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                component.set("v.addressFields", response.getReturnValue());
            }
            // handle the response error
        });
        $A.enqueueAction(action);
    },
    
    territoryFields: function(component, event, helper) {
        // Fetch territories on initialization
        var action = component.get("c.getTerritories");
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var territories = response.getReturnValue();
                var territoryOptions = [];
                territories.forEach(function(territory) {
                    territoryOptions.push({ label: territory, value: territory });
                });
                component.set("v.territories", territoryOptions);
            }
        });
        $A.enqueueAction(action);
    },
    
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
    
    getSelectedTerritories : function(component, event, helper) {
        var recordId = component.get("v.recordId");
        var action = component.get("c.getSelectedTerritories");

        action.setParams({
            "ruleId": recordId
        });

        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                component.set("v.selectedTerritories", response.getReturnValue());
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