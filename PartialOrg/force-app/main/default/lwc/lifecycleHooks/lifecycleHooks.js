import { LightningElement } from 'lwc';

export default class LifecycleHooks extends LightningElement {
    myList = [];
    constructor(){
        super();
        console.log("Constructor");
    }

    connectedCallback(){
        this.myList.push("Check1");
        console.log("Connected CallBack");
    }
   
    disconnectedCallback(){
        this.mylist = [];
        console.log("DisConnected CallBack");
    }

    renderedCallback(){
        console.log("Rendered CallBack");
    
    }

    errorCallback(error, stack){
        console.log("error details: " + error);

    }
}