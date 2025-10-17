import { LightningElement } from 'lwc';

export default class Child extends LightningElement {
    
    message='Hi I am from Child Component';
    handleClick(){
this.dispatchEvent(new CustomEvent('message',{detail:this.message}));
    }

}