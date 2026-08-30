({
    
    hadlerComponentEvent : function(component, event, helper) {
        var selectedterritory = event.getParam("Territoryassigned");
        var Display = event.getParam("Display");
        
        component.set("v.Display",Display);
        component.set("v.Territoryassigned",selectedterritory);
        var pageNumber = 1;
        helper.doInit(component, pageNumber, selectedterritory);
    },
    
    handleNext: function(component, event, helper) {
        var pageNumber = component.get("v.PageNumber");
        var selectedterritory = component.get("v.Territoryassigned");
        pageNumber++;
        helper.doInit(component, pageNumber, selectedterritory);
    },
     
    handlePrev: function(component, event, helper) {
        var pageNumber = component.get("v.PageNumber");
        var selectedterritory = component.get("v.Territoryassigned");
        pageNumber--;
        helper.doInit(component, pageNumber, selectedterritory);
    },
});