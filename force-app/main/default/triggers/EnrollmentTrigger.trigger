trigger EnrollmentTrigger on Enrollment__c (before insert, before update) {
    
    if(Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        
        set<Id> courseIds= new set<Id>();
        
        for(Enrollment__c record : Trigger.new) {
            if(record.Course__c != null) {
                courseIds.add(record.Course__c);
            }
        }
        
        Map<Id,Course_c__c> courseMap= new Map<Id,Course_c__c>();
        
        
        
        if(!courseIds.isEmpty()) {
            
            for(Course_c__c course : [SELECT Id, SeatsAvailable__c FROM Course_c__c WHERE Id IN :courseIds]) {
                courseMap.put(course.Id, course);
            }
        }
        
        map<Id,decimal> updateCourseMap= new map<Id,decimal>();
        
        for(Enrollment__c record : Trigger.new) {
            
            if(record.Course__c != null && courseMap.containsKey(record.Course__c)) {
                
                Course_c__c course= courseMap.get(record.Course__c);
                
                if(course.SeatsAvailable__c > 0) {
                    record.Status__c = 'Enrolled';
                    updateCourseMap.put(record.Course__c, course.SeatsAvailable__c);
                }
                else {
                    record.Status__c= 'Rejected';
                    record.addError('No more seats');
                    
                }                     
            } 
        }
        list<Course_c__c> courseList= new list<Course_c__c>();
        
        for(Id courseId : updateCourseMap.keyset()) {
            decimal seatCount= updateCourseMap.get(courseId);
            
            Course_c__c obj= new Course_c__c(Id=courseId, SeatsAvailable__c=seatCount-1);
            courseList.add(obj);
        }
        
        
        update courseList;
        
    }
}