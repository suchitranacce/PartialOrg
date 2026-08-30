({
	init : function(component, event, helper) {
        helper.HelperTerritoryHierarchy(component, event, helper);
        helper.HelperTerritorycolor(component, event, helper);
        
		
	},
    
    TerritoryListSelected: function (component, event, helper) {
        
        helper.Helpershape(component, event, helper);
    },
            
    onrowselection : function(component, event, helper) {
        var selectedterritory = event.getParam('row').Territory;
        
        component.set("v.Display",'True');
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
})