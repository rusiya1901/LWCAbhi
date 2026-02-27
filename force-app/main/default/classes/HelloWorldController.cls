public with sharing class HelloWorldController {

    @AuraEnabled(cacheable=true)
    public static String getGreeting(String name) {
        if (String.isBlank(name)) {
            return 'Hello, World!';
        }
        return 'Hello, ' + name + '!';
    }

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts() {
        return [
            SELECT Id, Name, Industry, Phone
            FROM Account
            WITH SECURITY_ENFORCED
            LIMIT 10
        ];
    }
}
