({
    doInit : function(component, event, helper) {
        helper.accountFields(component, event, helper);
        helper.addressFields(component, event, helper);
        helper.territoryFields(component, event, helper);
        helper.getRule(component, event, helper);
        helper.getSelectedTerritories(component, event, helper);
        helper.getAccountCriteria(component, event, helper);
        helper.getAddressCriteria(component, event, helper);
    },
    
    addAccountCriteria: function(component, event, helper) {
        var accountruleCriterias = component.get("v.accountruleCriterias");
        accountruleCriterias.push({ Field__c: accountruleCriterias.Field__c, Operator__c: accountruleCriterias.Operator__c, Value__c: accountruleCriterias.Value__c });
        component.set("v.accountruleCriterias", accountruleCriterias);
    },
    
    removeAccountCriteria: function(component, event, helper) {
        var index = event.getSource().get("v.value");
        var accountruleCriterias = component.get("v.accountruleCriterias");
        accountruleCriterias.splice(index, 1);
        component.set("v.accountruleCriterias", accountruleCriterias); 
    },
    
    addAddressCriteria: function(component, event, helper) {
        var addressruleCriterias = component.get("v.addressruleCriterias");
        addressruleCriterias.push({ Field__c: addressruleCriterias.Field__c, Operator__c: addressruleCriterias.Operator__c, Value__c: addressruleCriterias.Value__c });
        component.set("v.addressruleCriterias", addressruleCriterias);
    },
    
    removeAddressCriteria: function(component, event, helper) {
        var index = event.getSource().get("v.value");
        var addressruleCriterias = component.get("v.addressruleCriterias");
        addressruleCriterias.splice(index, 1);
        component.set("v.addressruleCriterias", addressruleCriterias); 
    },
    
    handleTerritoryChange: function(component, event, helper) {
        var selectedOptionsList = event.getParam("value");
        component.set("v.selectedTerritories", selectedOptionsList);
    },
    
    createRule: function(component, event, helper) {
        var newRule = component.get("v.rule");
        
        // Client-side validation for required fields
        if (!newRule.Name || !newRule.Start_Date__c || !newRule.End_Date__c || !newRule.Status__c || !newRule.Rule_Type__c) {
            // Alert the user to fill in all required fields
            let toastEvent = $A.get("e.force:showToast");
            toastEvent.setParams({
                "title": "Error",
                "message": "Please fill in all required fields: Name, Start Date, End Date,Status and Rule Type.",
                "type": "error"
            });
            toastEvent.fire();
            return; // Stop the function from proceeding
        }
        var action = component.get("c.saveRuleRecord");
        action.setParams({ 
            rule: newRule,
            accountruleCriterias: component.get("v.accountruleCriterias"),
            addressruleCriterias: component.get("v.addressruleCriterias"),
            selectedTerritories: component.get("v.selectedTerritories")
        });
        
        action.setCallback(this, function(response) {
            var toastEvent = $A.get("e.force:showToast");
            var state = response.getState();
            if (state === "SUCCESS") {
                // Navigate to the detail page of the newly created record
                var recordId = response.getReturnValue();
                
                toastEvent.setParams({
                    "title": "Success!",
                    "type":"Success",
                    "message": "Rule Updated successfully."
                });
                
                toastEvent.fire();
                console.log('recordId: ' + recordId);
                var navEvt = $A.get("e.force:navigateToSObject");
                navEvt.setParams({
                    "recordId": recordId,
                    "slideDevName": "detail"
                });
                navEvt.fire();
            } else {
                let errors = response.getError();
                let message = 'Unknown error'; // Default error message
                // Retrieve the error message sent by the server
                if (errors && Array.isArray(errors) && errors.length > 0) {
                    message = errors[0].message;
                }
                toastEvent.setParams({
                    "title": "Error!",
                    "type":"Error",
                    "message": message
                });
                
                toastEvent.fire();
            }
        });
        
        $A.enqueueAction(action);
    },
    
    cancel : function(component, event, helper) {
        // Navigate back to the object's home page
        
        var navEvt = $A.get("e.force:navigateToURL");
        navEvt.setParams({
            "url": "/lightning/o/Rule__c/home"
        });
        navEvt.fire();
    }
})