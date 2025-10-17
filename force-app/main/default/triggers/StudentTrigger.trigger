trigger StudentTrigger on Student__c (after insert) {
    
    if(Trigger.isAfter && Trigger.isInsert) {
        
        set<Id> courseIds= new set<Id> ();
        
        for(Student__c record : Trigger.New) {
            if(record.Course__c!=null) {
                courseIds.add(record.Course__c);
            }
        }
        
        list<Course_c__c> courseList= new list<Course_c__c> ();
        
        if(!courseIds.isEmpty()){
            courseList=[select Id, name, Total_Seats__c, SeatsAvailable__c from Course_c__c where Id in : courseIds];
        }
        
        for(Course_c__c record : courseList) {
            record.SeatsAvailable__c=record.Total_Seats__c - 1;
        }
        
        update courseList;
    }

}