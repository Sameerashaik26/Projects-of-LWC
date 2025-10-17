import { LightningElement, wire, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { NavigationMixin } from 'lightning/navigation';

import getAccounts from '@salesforce/apex/ldtHandler.getAccounts';
import saveAccount from '@salesforce/apex/ldtHandler.saveAccount';
import deleteAccount from '@salesforce/apex/ldtHandler.deleteAccount';

const COLUMNS = [
    { label: 'Name', fieldName: 'Name', editable: true },
    { label: 'Phone', fieldName: 'Phone', editable: true },
    { label: 'Industry', fieldName: 'Industry', editable: true },
    {
        type: 'button',
        typeAttributes: { label: 'View', name: 'view', variant: 'brand' }
    },
    {
        type: 'button-icon',
        typeAttributes: { iconName: 'utility:delete', name: 'delete', title: 'Delete' }
    }
];

export default class ldt extends NavigationMixin(LightningElement) {
    @track data = [];
    columns = COLUMNS;
    draftValues = [];

    // Load Accounts
    @wire(getAccounts)
    wiredAccounts({ data, error }) {
        if (data) {
            this.data = data;
        } else if (error) {
            this.showToast('Error', error.body.message, 'error');
        }
    }

    // Inline Save
    async handleSave(event) {
        const updatedFields = event.detail.draftValues[0];
        try {
            await saveAccount({ acc: updatedFields });
            this.showToast('Success', 'Account updated', 'success');
            this.draftValues = [];
            return refreshApex(this.data);
        } catch (error) {
            this.showToast('Error', error.body.message, 'error');
        }
    }

    // Row Actions
    async handleRowAction(event) {
        const actionName = event.detail.action.name;
        const row = event.detail.row;

        if (actionName === 'view') {
            this[NavigationMixin.Navigate]({
                type: 'standard__recordPage',
                attributes: {
                    recordId: row.Id,
                    objectApiName: 'Account',
                    actionName: 'view'
                }
            });
        } else if (actionName === 'delete') {
            try {
                await deleteAccount({ accountId: row.Id });
                this.showToast('Deleted', 'Account deleted', 'success');
                return refreshApex(this.data);
            } catch (error) {
                this.showToast('Error', error.body.message, 'error');
            }
        }
    }

    // Utility Toast
    showToast(title, message, variant) {
        this.dispatchEvent(new ShowToastEvent({ title, message, variant }));
    }
}