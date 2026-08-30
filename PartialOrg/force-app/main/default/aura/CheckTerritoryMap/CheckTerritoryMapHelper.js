({	  
     HelperTerritorysize : function(component, event, helper) {
        
        //var actions = [{label:'Select Template',name:'submit'}];
        
        component.set('v.columns', [
            {label: 'Territory', fieldName: 'Territory', type: 'text',initialWidth: 100},
            {label: 'Accounts', fieldName: 'Accountsize', type: 'number'},
            {label: 'Users', fieldName: 'Usersize', type: 'number'},
            {type:  'action',type: 'button-icon',typeAttributes:{iconName:'standard:location',iconClass:{fieldName: 'Territory'},variant: "bare"}},
        ]);
        
        var selectedValues = event.getParam("value");
        var action = component.get("c.getsize");
        action.setParams({
            TerritoryassignedList:selectedValues 
        });
        action.setCallback(this, function(response){
            var result =response.getReturnValue();
            component.set("v.TerritorySize",result);
            
        });
        $A.enqueueAction(action);
    },
})