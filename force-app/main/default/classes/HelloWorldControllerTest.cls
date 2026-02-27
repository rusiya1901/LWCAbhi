@IsTest
private class HelloWorldControllerTest {

    @IsTest
    static void testGetGreetingWithName() {
        String result = HelloWorldController.getGreeting('Abhi');
        System.assertEquals('Hello, Abhi!', result, 'Should return personalized greeting');
    }

    @IsTest
    static void testGetGreetingWithoutName() {
        String result = HelloWorldController.getGreeting('');
        System.assertEquals('Hello, World!', result, 'Should return default greeting for blank name');
    }

    @IsTest
    static void testGetGreetingWithNull() {
        String result = HelloWorldController.getGreeting(null);
        System.assertEquals('Hello, World!', result, 'Should return default greeting for null');
    }

    @IsTest
    static void testGetAccounts() {
        Account acc = new Account(Name = 'Test Account');
        insert acc;

        List<Account> accounts = HelloWorldController.getAccounts();
        System.assert(accounts.size() > 0, 'Should return at least one account');
    }
}
