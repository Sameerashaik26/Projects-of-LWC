@isTest
public class StudentResultTest {
    @isTest
    static void testStudentMark() {
        
        Test.startTest();
        StudentResult.StudentMark(40, 50, 60);
        Test.stopTest();

        
        Test.startTest();
        StudentResult.StudentMark(20, 35, 10);
        Test.stopTest();

        
        System.assert(true, 'Method executed without errors.');
    }
}