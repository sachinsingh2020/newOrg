public class AccountController {
  @AuraEnabled(cacheable=true)
  public static Account func(Id recordId) {
    Account acc = [SELECT Id, Name, Type FROM Account WHERE Id = :recordId];
    return acc;
  }

  @AuraEnabled(cacheable=true)
  public static Account newFunction(String str) {
    Account acc = [
      SELECT Id, Name, Rating
      FROM Account
      WHERE Name = :str
      LIMIT 1
    ];
    return acc;
  }

  public static List<Account> fetch10Accounts() {
    return [SELECT Id, Name, Phone, Industry FROM Account LIMIT 10];
  }
}
