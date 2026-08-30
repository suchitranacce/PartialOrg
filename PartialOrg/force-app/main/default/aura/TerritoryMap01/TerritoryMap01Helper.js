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
    
    
})