({
    Onchnagehandler: function (component, event, helper) {
        helper.Helpershape(component, event, helper);
        helper.HelperTerritorysize(component, event, helper);
        
    },
    
    handleClick: function (component, items, helper) {
        var items = [];
        for (var i = 0; i < component.get("v.Territorys").length; i++) {
            items.push(component.get("v.Territorys")[i].value);
        }
        component.set("v.selectedGenreList", items);
        
        helper.Helperselectallshape(component, items, helper);
        helper.HelperselectallTerritorysize(component, items, helper);
    },
    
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
    
    onrowselection : function(component, event, helper) {
        var componentEvent = component.getEvent("cmpEvent");
        var Territoryassigned = event.getParam('row').Territory;
        //component.set("v.Territoryassigned",Territoryassigned);
        
        componentEvent.setParams({
            "Territoryassigned" : Territoryassigned,
            "Display" : 'True'
        });
        
        componentEvent.fire();
    }
});