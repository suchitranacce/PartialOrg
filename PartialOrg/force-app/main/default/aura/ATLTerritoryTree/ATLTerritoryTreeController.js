({
	init : function(component, event, helper) {
		var action = component.get("c.TerritoryTree");
        
        action.setCallback(this, function(response){
            var result =response.getReturnValue();
            component.set("v.items",result);
            
        });
        $A.enqueueAction(action);
	}
})