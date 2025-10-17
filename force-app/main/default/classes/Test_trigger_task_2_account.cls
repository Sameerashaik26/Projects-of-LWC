@isTest
public class Test_trigger_task_2_account {

    @isTest
    static void testInsertAccountWithBankingIndustry() {
        // Step 1: Insert an Account with Industry = Banking
        Account acc = new Account(Name = 'Test Bank Account', Industry = 'Banking');
        insert acc;

        // Step 2: Query related Contacts
        List<Contact> contacts = [SELECT Id, LastName, AccountId FROM Contact WHERE AccountId = :acc.Id];

        // Step 3: Assert that at least one Contact was created
        System.assertEquals(1, contacts.size(), 'One contact should be created for Banking account');
        System.assertEquals('contact0', contacts[0].LastName, 'Contact LastName should be contact0');
    }

    @isTest
    static void testInsertAccountWithNonBankingIndustry() {
        // Step 1: Insert an Account with Industry ≠ Banking
        Account acc = new Account(Name = 'Test IT Account', Industry = 'IT');
        insert acc;

        // Step 2: Query related Contacts
        List<Contact> contacts = [SELECT Id FROM Contact WHERE AccountId = :acc.Id];

        // Step 3: Assert that no Contact was created
        System.assertEquals(0, contacts.size(), 'No contact should be created for non-Banking account');
    }

    @isTest
    static void testUpdateAccountToBanking() {
        // Step 1: Insert Account with non-Banking industry
        Account acc = new Account(Name = 'Test Update Account', Industry = 'Education');
        insert acc;

        // Step 2: Update Industry → Banking
        acc.Industry = 'Banking';
        update acc;

        // Step 3: Query related Contacts
        List<Contact> contacts = [SELECT Id, LastName FROM Contact WHERE AccountId = :acc.Id];

        // Step 4: Assert Contact was created after update
        System.assertEquals(1, contacts.size(), 'One contact should be created when Industry is updated to Banking');
    }
}