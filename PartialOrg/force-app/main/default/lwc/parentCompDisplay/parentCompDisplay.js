import { LightningElement } from 'lwc';

export default class Parent extends LightningElement {

    message = 'Updated count will appear here!';
    parentmsg= 'From Parent';
    
    updateMessage(event) {
        this.message = event.detail.message;
    }
}