({
	Helpershape : function(component, event, helper) {
        var selectedRows = event.getParam('selectedRows');
        var setRows = [];
        for ( var i = 0; i < selectedRows.length; i++ ) {
            
            setRows.push(selectedRows[i].Territory);

        }
        var action = component.get("c.getShape");
        action.setParams({
            TerritoryassignedList:setRows 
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
    
    doInit: function (component, pageNumber, selectedterritory) {
        // call getLocation apex class method
        
        var action = component.get("c.getLocation");
        
        action.setParams({
            
            Territoryassigned:selectedterritory,
            pageNumber:pageNumber
            
        });
        
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                // set mapMarkersData attribute values with 'accountLocationWrapper' data
                var resultData = response.getReturnValue();
                component.set('v.mapMarkersData',resultData.accountList);
                console.log(resultData.accountList);
                component.set("v.PageNumber", resultData.pageNumber);
                component.set("v.TotalRecords", resultData.totalRecords);
                component.set("v.RecordStart", resultData.recordStart);
                component.set("v.RecordEnd", resultData.recordEnd);
                component.set("v.TotalPages", Math.ceil(resultData.totalRecords / 8));
                
                
                // set map markers title
                component.set('v.markersTitleData', 'Account Address');
                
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
    },
    
    HelperTerritorycolor : function(component, event, helper) {
        var action = component.get("c.territoryColor");
        action.setCallback(this, function(response){
            var state = response.getState();
            if (state === "SUCCESS") {                
                var custs = [];
                var conts = response.getReturnValue();
                for(var key in conts){
                    custs.push({value:conts[key], key:key});
                }
                component.set("v.TerritoryColor", custs);
            } 
        }); 
        $A.enqueueAction(action);
    },
    
    HelperTerritoryHierarchy : function(component, event, helper) {
        var columns = [
            {type: 'text',fieldName: 'Territory',label: 'Territory'},
            {type: 'number',fieldName: 'Accountsize',label: 'Accounts',initialWidth: 350,cellAttributes: { alignment: 'Left' }},
            {type: 'number',fieldName: 'Usersize',label: 'Users',initialWidth: 250,cellAttributes: { alignment: 'Left' }},
            {type:'action',type: 'button-icon',initialWidth: 150,typeAttributes:{iconName:'standard:location',iconClass:{fieldName: 'Territory'},variant: "bare"}},
        ];

        component.set('v.gridColumns', columns);
        
        
        var action = component.get("c.TerritoryTree");
        
        action.setCallback(this, function(response){
            var result =response.getReturnValue();
            result.forEach(function recurse(x) {
                if(x.items) {
                    x.items.forEach(recurse);
                    x._children = x.items;
                    delete x.items;
                }
            });
            
            component.set("v.gridData",result);
            
        });
        $A.enqueueAction(action);
    }
    
})