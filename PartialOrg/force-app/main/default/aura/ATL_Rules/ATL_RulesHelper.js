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
    }
		
	
})