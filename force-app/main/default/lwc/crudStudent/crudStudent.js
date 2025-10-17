import { LightningElement } from 'lwc';
import { createRecord } from 'lightning/uiRecordApi'
import { updateRecord } from 'lightning/uiRecordApi';
import { deleteRecord } from 'lightning/uiRecordApi';
import Student from '@salesforce/schema/STUDENTZ__c'
import name from '@salesforce/schema/STUDENTZ__c.Name'
import recordId from '@salesforce/schema/STUDENTZ__c.Id'
import {ShowToastEvent} from 'lightning/platformShowToastEvent'

export default class Cred_student extends LightningElement {
    name='';
    recordId='';
    upname='';
    recordIdD='';
    changeHandlerdelete(event){
        this.recordIdD=event.target.value;
        console.log(this.recordIdD);

    }
    deleteHandler(event){
        console.log('delete handler called');;
        deleteRecord(this.recordIdD)
            .then(result=>{
                console.log('student deleted',result);
                this.dispatchEvent(new ShowToastEvent({
                    title:'Success',
                    message:'Student deleted successflly',
                    variant:'success'
                }))
            })
            .catch(error=>{
                console.log('error',error);
                this.dispatchEvent(new ShowToastEvent({
                    title:'Error',
                    message:error.body.message,
                    variant:'error'
                }))
                
            })
            .finally(()=>{
                console.log('deleted successfully');
            })};
    
    changeHandlerupdate(event){
        if(event.target.name==='recordId'){
        this.recordId=event.target.value;}
        else if(event.target.name==='upname'){
            this.upname=event.target.value;
        }}

    updateHandler(event){
        const fields={};
        fields[name.fieldApiName]=this.upname;
        fields[recordId.fieldApiName]=this.recordId;
        updateRecord({fields})
            .then(result=>{
                console.log('student updated',result);
                this.dispatchEvent(new ShowToastEvent({
                    title:'Success',
                    message:'Student updated successfully',
                    variant:'success'
                }))
                
            })
            .catch(error=>{
                console.log('error',error);})
        

    }    

    changeHandler(event){
        this.name=event.target.value;

    }
    createHandler(event){
        const fields={};
        fields[name.fieldApiName]=this.name;



        createRecord({apiName:Student.objectApiName,fields})
            .then(result=>{
                console.log('student created',result);
                this.dispatchEvent(new ShowToastEvent({
                    title:'Success',
                    message:'Student created successfully',
                    variant:'success'
                }))
                
            })
            .catch(error=>{
                console.log('error',error);
                this.dispatchEvent(new ShowToastEvent({
                    title:'Error',
                    message:error.body.message,
                    variant:'error'
                }))
            })
           
        }}