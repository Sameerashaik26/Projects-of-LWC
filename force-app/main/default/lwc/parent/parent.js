import { LightningElement } from 'lwc';

export default class Parent extends LightningElement {
    
    showMessage;

    childMessageHandler(event){
        console.log('Message from Child Component: '+event.detail);
        this.showMessage=event.detail;
    }
}