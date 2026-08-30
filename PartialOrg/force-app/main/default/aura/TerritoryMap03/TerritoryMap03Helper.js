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
                component.set("v.TotalPages", Math.ceil(resultData.totalRecords / 5));
                
                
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
    }
})