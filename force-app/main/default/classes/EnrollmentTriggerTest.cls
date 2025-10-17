@isTest
public class EnrollmentTriggerTest {
    
    @isTest
    public static void testEnrollmentRecordPositive () {
        
        Course_c__c trc= new Course_c__c(Name='Salesforce', SeatsAvailable__c=10);
        insert trc;
        
        Enrollment__c obj= new Enrollment__c(Course__c= trc.Id);
        insert obj;
        
        Enrollment__c enroll=[select Id, Status__c from Enrollment__c where Id =: obj.Id];
        assert.areEqual('Enrolled', enroll.Status__c);
    }
    
    @isTest
    public static void testEnrollmentRecordNegative () {
        
        Course_c__c trc= new Course_c__c(Name='Salesforce', SeatsAvailable__c=0);
        insert trc;
        
        Enrollment__c obj= new Enrollment__c(Course__c= trc.Id);
        insert obj;
        
        Enrollment__c enroll=[select Id, Status__c from Enrollment__c where Id =: obj.Id];
        assert.areEqual('Rejected', enroll.Status__c);
    }
}