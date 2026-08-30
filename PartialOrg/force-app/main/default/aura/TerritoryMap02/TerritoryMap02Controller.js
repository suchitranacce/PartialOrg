({
    
    //get Territory Value
    doinit : function(component, event, helper) {
        var action = component.get("c.getTerritory");
        action.setCallback(this, function(response){
            var result =response.getReturnValue();
            component.set("v.Territorys",result);
        });
        $A.enqueueAction(action);
    },
    
    Onchnagehandler : function(component, event, helper) {
        helper.Helperaccsize(component, event, helper);
        helper.Helperusersize(component, event, helper);
        helper.doInit(component, event, helper);
        
        
    }
});