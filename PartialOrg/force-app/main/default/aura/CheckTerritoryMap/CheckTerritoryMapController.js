({
	//get Territory Value
    doinit : function(component, event, helper) {
        var action = component.get("c.getTerritory");
        action.setCallback(this, function(response){
            var result =response.getReturnValue();
            var plValues = [];
            for (var i = 0; i < result.length; i++) {
                plValues.push({
                    label: result[i].Name,
                    value: result[i].Name
                });
            }
            component.set("v.Territorys",plValues);
        });
        $A.enqueueAction(action);
    },
    
     Onchnagehandler: function (component, event, helper) {
        // alert('Selected Territotory');
       // helper.Helpershape(component, event, helper);
        helper.HelperTerritorysize(component, event, helper);
        
    },
    
    onrowselection : function(component, event, helper) {
        alert('Selected single row Territory');
    }
})