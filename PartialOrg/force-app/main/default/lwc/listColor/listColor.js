import { LightningElement, track } from 'lwc';

export default class ListColor extends LightningElement {
   @track color = ['red','blue', 'green'];
}