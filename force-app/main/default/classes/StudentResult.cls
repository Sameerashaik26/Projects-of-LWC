public class StudentResult {
    
    public static void StudentMark(integer m1,integer m2,integer m3){
        string result;
        
        if(m1>=35){
            result='pass';
            system.debug('result is ::: '  + result);
        }
        else{
            result='fail';
            system.debug('result is ::: '  + result);
            
        }
        
        if(m2>=35)
        {
            result='pass';
            system.debug('result is ::: '  + result);
        }
        else{
            result='fail';
            system.debug('result is ::: '  + result);
            
        }
        if(m3>=35)
        {
            result='pass';
            system.debug('result is ::: '  + result);            
        }
        else{
            result='fail';
            system.debug('result is ::: '  + result);
            
        }
    }
    
}