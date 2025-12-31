public class AccountLWC {
  @AuraEnabled(cacheable=true)
  public static List<Contact> getRelatedContact(Id recordId) {
    try {
      return [
        SELECT Id, LastName, Email
        FROM Contact
        WHERE AccountId = :recordId
      ];
    } catch (Exception e) {
      throw new AuraHandledException(e.getMessage());
    }
  }

  @AuraEnabled(cacheable=true)
  public static List<sObject> getAccountRelatedOpporuntityAndContact(
    Id recordId
  ) {
    try {
      Opportunity opp = [
        SELECT Name, Amount, CloseDate
        FROM Opportunity
        WHERE AccountId = :recordId
        ORDER BY CreatedDate DESC
        LIMIT 1
      ];
      Contact cont = [
        SELECT LastName
        FROM Contact
        WHERE AccountId = :recordId
        ORDER BY CreatedDate DESC
        LIMIT 1
      ];

      List<sObject> results = new List<sObject>();

      results.add(opp);
      results.add(cont);
      return results;
    } catch (Exception e) {
      throw new AuraHandledException(e.getMessage());
    }
  }

  @AuraEnabled(cacheable=true)
  public static List<List<String>> getAccountRelatedContactAndHighestAmountOpp(
    String letter
  ) {
    try {
      String myName;

      List<Account> accList = new List<Account>();

      if (letter == 'Other') {
        accList = [
          SELECT
            Name,
            (
              SELECT Name
              FROM Opportunities
              ORDER BY Amount DESC
              LIMIT 1
            ),
            (
              SELECT Name
              FROM Contacts
              ORDER BY CreatedDate DESC
              LIMIT 1
            )
          FROM Account
          WHERE
            Name LIKE :'0%'
            OR Name LIKE :'1%'
            OR Name LIKE :'2%'
            OR Name LIKE :'3%'
            OR Name LIKE :'4%'
            OR Name LIKE :'5%'
            OR Name LIKE :'6%'
            OR Name LIKE :'7%'
            OR Name LIKE :'8%'
            OR Name LIKE :'_%'
            OR Name LIKE :'!%'
            OR Name LIKE :'@%'
            OR Name LIKE :'$%'
            OR Name LIKE :'#%'
            OR Name LIKE :'&%'
            OR Name LIKE :'^%'
            OR Name LIKE :'*%'
            OR Name LIKE :'(%'
            OR Name LIKE :')%'
            OR Name LIKE :'-%'
            OR Name LIKE :'+%'
            OR Name LIKE :'=%'
        ];
      } else {
        if (letter == 'All') {
          myName = '%';
        } else {
          myName = letter + '%';
        }

        accList = [
          SELECT
            Name,
            (
              SELECT Name
              FROM Opportunities
              ORDER BY CreatedDate DESC
              LIMIT 1
            ),
            (
              SELECT Name
              FROM Contacts
              ORDER BY CreatedDate DESC
              LIMIT 1
            )
          FROM Account
          WHERE Name LIKE :myName
        ];
      }

      List<List<String>> results = new List<List<String>>();
      for (Account acc : accList) {
        List<String> strList = new List<String>();
        strList.add(acc.Name);

        if (!acc.Opportunities.isEmpty()) {
          strList.add(acc.Opportunities[0].Name);
        } else {
          strList.add('No Opportunity');
        }

        if (!acc.Contacts.isEmpty()) {
          strList.add(acc.Contacts[0].Name);
        } else {
          strList.add('No Contact');
        }

        results.add(strList);
      }

      return results;
    } catch (Exception e) {
      throw new AuraHandledException(e.getMessage());
    }
  }
}
