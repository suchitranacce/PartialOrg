// import { LightningElement, api } from 'lwc';
// //import { publish } from 'lightning/messageService';
// //import MyMessageChannel from '@salesforce/messageChannel/MyMessageChannel'; 

// export default class CreateValueExchangeItemFormLwc extends LightningElement {
//  @api accountId;
//  @api messageData = 'Default Message';

//     handleCancel() {
//         const closeTabEvent = new CustomEvent('closetabrequested');
//         this.dispatchEvent(closeTabEvent);
//         console.log('Close tab event dispatched.');
        
//        // window.history.back();
//     }

// }

import { LightningElement, api } from 'lwc';

export default class CloseCurrentTabLWC extends LightningElement {
    @api closeTab; // Callback function passed from the VF page

     handleCancel() {
        console.log('Close button clicked in LWC, calling VF callback.');
        if (this.closeTab) {
            this.closeTab();
        } else {
            console.warn('Callback function from VF page not provided.');
            // Fallback to LWC-only close attempt (less reliable)
            if (window.sforce && window.sforce.one) {
                window.sforce.one.back();
            } else {
                window.history.back();
            }
           window.close();
         //  window.history.back();
        }
    }
}