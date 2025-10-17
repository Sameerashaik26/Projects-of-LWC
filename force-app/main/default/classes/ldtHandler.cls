public with sharing class ldtHandler {
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {
        return [SELECT Id, Name, Phone, Industry FROM Account LIMIT 50];
    }

    @AuraEnabled
    public static Account saveAccount(Account acc) {
        upsert acc;
        return acc;
    }

    @AuraEnabled
    public static void deleteAccount(Id accountId) {
        delete [SELECT Id FROM Account WHERE Id = :accountId];
    }
}