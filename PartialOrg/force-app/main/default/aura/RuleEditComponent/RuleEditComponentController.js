// RuleEditComponentController.js
({
    init : function(component, event, helper) {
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
    
    saveRecord : function(component, event, helper) {
        var editRule = component.get("v.rule");
        var action = component.get("c.updateRule");
        
        action.setParams({
            "rule": editRule
        });
        
        action.setCallback(this, function(response) {
            var toastEvent = $A.get("e.force:showToast");
            var state = response.getState();
            var recordId = response.getReturnValue();
            if (state === "SUCCESS") {
                
                
                toastEvent.setParams({
                    "title": "Success!",
                    "type":"Success",
                    "message": "Rule Updated successfully."
                });
                
                toastEvent.fire();
                console.log('recordId: ' + recordId);
                
                
                
                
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
            
            var navEvt = $A.get("e.force:navigateToSObject");
                navEvt.setParams({
                    "recordId": recordId,
                    "slideDevName": "detail"
                });
                navEvt.fire();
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