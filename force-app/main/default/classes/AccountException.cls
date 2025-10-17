public class AccountException extends Exception {
    public static void updateAccounts(){
        try{
            list<Account> acclist = [select Id,name from Account Limit 101];
        }
        catch(DmlException e){
            system.debug(e.getMessage()); 
        }
        catch(Exception e){
           system.debug(e.getMessage()); 
        }
    }

}