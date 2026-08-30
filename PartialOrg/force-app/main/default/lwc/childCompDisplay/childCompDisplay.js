import { LightningElement, api } from 'lwc';

export default class Child extends LightningElement {
    @api parmsg;
    count = 0;

    increaseCount() {
        this.dispatchEvent(new CustomEvent('increasecount', {
            detail: {
                message: 'Increased count to ' + (++this.count)
            }
        }));
    }
}