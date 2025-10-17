public class AccountsList {
 public void ListOfAccounts(){
        List<Account> accList=[select Id,Name,(select Id,name from contacts) from Account];
                               if(Acclist.size()>0){
                                   for(Account Acc:Acclist){
                                        system.debug(Acc.Name);
                                        system.debug(Acc.contacts);
                                   }
                               }
    }
}