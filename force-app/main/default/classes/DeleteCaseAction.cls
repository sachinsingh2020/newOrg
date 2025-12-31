public class DeleteCaseAction {
  public class Request {
    @InvocableVariable(label='Case Id' required=true)
    public Id caseId;
  }

  public class Response {
    @InvocableVariable(label='Case Id')
    public Id caseId;

    @InvocableVariable(label='Subject')
    public String subject;

    @InvocableVariable(label='Description')
    public String description;

    @InvocableVariable(label='Status')
    public String status;

    @InvocableVariable(label='Priority')
    public String priority;

    @InvocableVariable(label='Case Origin')
    public String origin;

    @InvocableVariable(label='Type')
    public String type;

    @InvocableVariable(label='Success')
    public Boolean success;

    @InvocableVariable(label='Message')
    public String message;
  }

  @InvocableMethod(
    label='Delete Case Records'
    description='Deletes the specified Case records and returns their details'
  )
  public static List<Response> deleteCaseMethod(List<Request> requests) {
    List<Response> results = new List<Response>();

    Set<Id> caseIds = new Set<Id>();
    for (Request req : requests) {
      if (req.caseId != null) {
        caseIds.add(req.caseId);
      }
    }

    if (caseIds.isEmpty()) {
      return results;
    }

    // Query details BEFORE delete
    List<Case> casesToDelete = [
      SELECT Id, Subject, Description, Status, Priority, Origin, Type
      FROM Case
      WHERE Id IN :caseIds
    ];

    Database.DeleteResult[] deleteResults = Database.delete(
      casesToDelete,
      false
    );

    for (Integer i = 0; i < deleteResults.size(); i++) {
      Response res = new Response();
      Case c = casesToDelete[i];

      // Always include details
      res.caseId = c.Id;
      res.subject = c.Subject;
      res.description = c.Description;
      res.status = c.Status;
      res.priority = c.Priority;
      res.origin = c.Origin;
      res.type = c.Type;

      if (deleteResults[i].isSuccess()) {
        res.success = true;
        res.message = 'Case deleted successfully';
      } else {
        res.success = false;
        res.message = deleteResults[i].getErrors()[0].getMessage();
      }

      results.add(res);
    }

    return results;
  }
}
