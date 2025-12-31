public class ContactLWC {
  @AuraEnabled(cacheable=false)
  public static Contact createContact(
    String firstName,
    String lastName,
    String email
  ) {
    try {
      Contact c = new Contact(
        FirstName = firstName,
        LastName = lastName,
        Email = email
      );

      insert c;
      return c;
    } catch (Exception e) {
      throw new AuraHandledException(e.getMessage());
    }
  }
}
