trigger TriggerLead on Lead (before update) {
    if(Trigger.isBefore && Trigger.isUpdate){
        for(Lead leadRec : Trigger.new){
            if(leadRec.LeadSource==null)
            {
                leadRec.LeadSource='Other';
            }
}
}
}