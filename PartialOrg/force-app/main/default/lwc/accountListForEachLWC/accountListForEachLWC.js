import { LightningElement, wire } from 'lwc';
import getAccountList from '@salesforce/apex/AccountHelper.getAccountList';
import fetchContactList from '@salesforce/apex/FetchContacts.fetchContactList';

export default class AccountListForEachLWC extends LightningElement {
    //@wire(getAccountList) accounts;

    @wire(fetchContactList) accounts;
}