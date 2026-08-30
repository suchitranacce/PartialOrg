({
	Helperaccsize : function(component, event, helper) {
        var selectedterritory = component.find('Territory').get("v.value");
        component.set("v.Territoryassigned",selectedterritory);
        var action = component.get("c.accountsize");
        
        action.setParams({
            
            Territoryassigned:selectedterritory
            
        });
        
        
        action.setCallback(this, function(response){
            var result =response.getReturnValue();
            if(result!=null){
                component.set("v.accsize",result);
            }
        });
        $A.enqueueAction(action);
    },
    
    Helperusersize : function(component, event, helper) {
        var selectedterritory = component.find('Territory').get("v.value");
        var action = component.get("c.Usersize");
        
        action.setParams({
            
            Territoryassigned:selectedterritory
            
        });
        
        
        action.setCallback(this, function(response){
            var result =response.getReturnValue();
            if(result!=null){
                component.set("v.usersize",result);
            }
        });
        $A.enqueueAction(action);
    },
    
    doInit: function (component, event, helper) {
        // call getLocation apex class method
        var selectedterritory = component.find('Territory').get("v.value");
        var action = component.get("c.getLocation");
        
        action.setParams({
            
            Territoryassigned:selectedterritory
            
        });
        
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                // set mapMarkersData attribute values with 'accountLocationWrapper' data
                
                component.set('v.mapMarkersData',response.getReturnValue());
                
                
                // set map markers title
                component.set('v.markersTitleData', 'Accounts');
                
            }
            else if (state === "INCOMPLETE") {
                // do something
            }
                else if (state === "ERROR") {
                    var errors = response.getError();
                    if (errors) {
                        if (errors[0] && errors[0].message) {
                            console.log("Error message: " +
                                        errors[0].message);
                        }
                    } else {
                        console.log("Unknown error");
                    }
                }
        });
        $A.enqueueAction(action);
    }
})