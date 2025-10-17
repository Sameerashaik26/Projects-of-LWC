public class GreetStudent {
    public void StudentList(){
list<string> students=new list<string>();
       students.add('Maya');
        students.add('Megha');
        students.add('preethi');
        students.add('geetha');
        system.debug(students.size());
        for(string student :students){
            system.debug(student);
        }
}
}