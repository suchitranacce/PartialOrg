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
        component.set("v.displaySave", "true");
        helper.Helperaccsize(component, event, helper);
        helper.Helperusersize(component, event, helper);
        var selectedterritory = component.find('Territory').get("v.value");
        var pageNumber = 1;
        helper.doInit(component, pageNumber, selectedterritory);
        
        var selectedvalue = component.find('Territory').get("v.value");
        if(selectedvalue == 'California'){
            component.set('v.mapMarkers', [
                {
                    location: {
                        Country: 'USA',
                    },
                    icon: 'standard:account',
            		title: 'Tender Greens',
                    type: 'Polygon',
                    paths: [
                        { lat: 48.351841, lng: -124.684156 },
                        { lat: 48.975863, lng: -117.103590 },
                        { lat: 42.028047, lng: -117.059645 },
                        { lat: 42.010158, lng: -114.103135 },
                        { lat: 37.082017, lng: -114.076816 },
                        { lat: 35.018154, lng: -114.655842 },
                        { lat: 32.812422, lng: -114.576884 },
                        { lat: 32.613119, lng: -117.156184 },
                        { lat: 35.875785, lng: -121.393605 },
                        { lat: 40.406443, lng: -124.367696 },
                    ],
                        strokeColor: 'black',
                        strokeOpacity: 0.45,
                        strokeWeight: 2,
                        fillColor: 'orange',
                        fillOpacity: 0.5,
                        },
                    ]);
                }
                if(selectedvalue == 'Cardiology'){
                component.set('v.mapMarkers', [
                {
                location: {
                Country: 'USA',
                },
                type: 'Polygon',
                paths: [
                { lat: 48.975863, lng: -117.103590 },
                { lat: 42.028047, lng: -117.059645 },
                { lat: 42.010158, lng: -114.103135 },
                { lat: 37.082017, lng: -114.076816 },
                { lat: 35.018154, lng: -114.655842 },
                { lat: 32.812422, lng: -114.576884 },
                { lat: 31.363075, lng: -109.102452 },
                { lat: 32.057169, lng: -103.075313 },
                { lat: 36.976959, lng: -103.048993 },
                { lat: 37.040011, lng: -102.127815 },
                { lat: 41.004994, lng: -102.154133 },
                { lat: 41.004994, lng: -104.075449 },
                { lat: 49.023078, lng: -104.075449 },
            ],
                    strokeColor: 'black',
                    strokeOpacity: 0.45,
                    strokeWeight: 2,
                    fillColor: 'Green',
                    fillOpacity: 0.5,
                    },
                    ]);
        }
        if(selectedvalue == 'North_Cardio'){
            component.set('v.mapMarkers', [
                {
                    location: {
                        Country: 'USA',
                    },
                    type: 'Polygon',
                    paths: [
                        { lat: 32.057169, lng: -103.075313 },
                        { lat: 36.976959, lng: -103.048993 },
                        { lat: 37.040011, lng: -102.127815 },
                        { lat: 41.004994, lng: -102.154133 },
                        { lat: 41.004994, lng: -104.075449 },
                        { lat: 49.023078, lng: -104.075449 },
                        { lat: 48.995441, lng: -95.223481 },
                        { lat: 47.983775, lng: -89.591133 },
                        { lat: 46.555175, lng: -90.459673 },
                        { lat: 45.217877, lng: -86.511765 },
                        { lat: 39.323658, lng: -87.564540 },
                        { lat: 34.983641, lng: -85.616905 },
                        { lat: 29.877320, lng: -84.801005 },
                        { lat: 29.396924, lng: -94.697094 },
                        { lat: 26.066286, lng: -97.302713 },
                        { lat: 31.798033, lng: -106.382901 },
                    ],
                        strokeColor: 'black',
                        strokeOpacity: 0.45,
                        strokeWeight: 2,
                        fillColor: 'Yellow',
                        fillOpacity: 0.5,
                        },
                    ]);
                }
                if(selectedvalue == 'East_onco'){
                component.set('v.mapMarkers', [
                
                {
                location: {
                Country: 'USA',
                },
                title: 'Eastern time',
                type: 'Polygon',
                paths: [
                { lat: 47.983775, lng: -89.591133 },
                { lat: 46.555175, lng: -90.459673 },
                { lat: 45.217877, lng: -86.511765 },
                { lat: 39.323658, lng: -87.564540 },
                { lat: 34.983641, lng: -85.616905 },
                { lat: 29.877320, lng: -84.801005 },
                { lat: 25.235903, lng: -81.063651 },
                { lat: 26.373232, lng: -80.037195 },
                { lat: 30.944116, lng: -81.484761 },
                { lat: 35.478105, lng: -75.694496 },
                { lat: 40.574562, lng: -73.931097 },
                { lat: 41.684684, lng: -70.246383 },
                { lat: 43.886323, lng: -69.983189 },
                { lat: 44.901829, lng: -67.035417 },
                { lat: 47.434768, lng: -67.982915 },
                { lat: 47.274295, lng: -69.614718 },
                { lat: 45.125103, lng: -71.614990 },
                { lat: 44.994966, lng: -74.983872 },
                { lat: 42.057059, lng: -83.169201 },
                { lat: 46.064310, lng: -83.827186 },
            ],
                    strokeColor: 'black',
                    strokeOpacity: 0.45,
                    strokeWeight: 2,
                    fillColor: 'Red',
                    fillOpacity: 0.5,
                    },
                    ]);
        }
        
        
    },
    
    handleNext: function(component, event, helper) {
        var pageNumber = component.get("v.PageNumber");
        var selectedterritory = component.find('Territory').get("v.value");
        pageNumber++;
        helper.doInit(component, pageNumber, selectedterritory);
    },
     
    handlePrev: function(component, event, helper) {
        var pageNumber = component.get("v.PageNumber");
        var selectedterritory = component.find('Territory').get("v.value");
        pageNumber--;
        helper.doInit(component, pageNumber, selectedterritory);
    },
});