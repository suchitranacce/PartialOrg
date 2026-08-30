({
	Helpershape : function(component, event, helper) {
        var selectedValues = event.getParam("value");
        var action = component.get("c.getShape");
        action.setParams({
            TerritoryassignedList:selectedValues 
        });
        
        action.setCallback(this, function(response){
            var result =response.getReturnValue();
            var a = result.mapMarker1;
            var b = result.mapMarker2;
            Array.prototype.push.apply(a, b);
            component.set("v.mapMarkers",a);
        });
        $A.enqueueAction(action);
        
        component.set('v.listView', "hidden");
    },
    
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
    
    Helperselectallshape : function(component, items, helper) {
        //var selectedValues = event.getParam("value");
        var action = component.get("c.getShape");
        action.setParams({
            TerritoryassignedList:items 
        });
        
        action.setCallback(this, function(response){
            var result =response.getReturnValue();
            var a = result.mapMarker1;
            var b = result.mapMarker2;
            Array.prototype.push.apply(a, b);
            component.set("v.mapMarkers",a);
        });
        $A.enqueueAction(action);
        
        component.set('v.listView', "hidden");
    },
    
    HelperselectallTerritorysize : function(component, items, helper) {
        
        //var actions = [{label:'Select Template',name:'submit'}];
        
        component.set('v.columns', [
            {label: 'Territory', fieldName: 'Territory', type: 'text',initialWidth: 100},
            {label: 'Accounts', fieldName: 'Accountsize', type: 'number'},
            {label: 'Users', fieldName: 'Usersize', type: 'number'},
            {type:  'action',type: 'button-icon',typeAttributes:{iconName:'standard:location',iconClass:{fieldName: 'Territory'},variant: "bare"}},
        ]);
        
        //var selectedValues = event.getParam("value");
        var action = component.get("c.getsize");
        action.setParams({
            TerritoryassignedList:items 
        });
        action.setCallback(this, function(response){
            var result =response.getReturnValue();
            component.set("v.TerritorySize",result);
            
        });
        $A.enqueueAction(action);
    }
    
    
})