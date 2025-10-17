public class EnrollmentService { 
    
    public static map<string,Id> courseMap=new map<string,Id> ();
    
    public static void fetchAvailableCourse() {
        
        list<Course_c__c> courseList=[select Id, Name , SeatsAvailable__c 
                                             from Course_c__c where SeatsAvailable__c > 0];
        
        for(Course_c__c record : courseList) {
            
            system.debug('Available Course = ' + record.Name + ', Seats Available = ' + record.SeatsAvailable__c);
            
            if(record.Name=='Salesforce'){
                courseMap.put('Salesforce', record.Id);
            }
            else if(record.Name=='Java'){
                courseMap.put('Java', record.Id);
            }
        }
        
    }
    public static void enrollStudentIntoCourse(string studentName, string courseName) {
        
        EnrollmentService.fetchAvailableCourse();
        
       	Student__c obj= new Student__c();
        obj.Name=studentName;
        obj.Course__c=courseMap.get(courseName);
        insert obj;
        
    }
}