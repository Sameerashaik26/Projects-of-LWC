public class FruitsList {
 public void Listbasics(){
        list<string> fruits=new list<string>();
        fruits.add('apple');
        fruits.add('banana');
        fruits.add('pineapple');
        fruits.add('grapes');
        system.debug(fruits.size());
        for(string fruit : fruits){
            system.debug(fruit);
        }
    }
}