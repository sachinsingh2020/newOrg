public class CreateCaseAction {
  public class Request {
    @InvocableVariable(label='Subject' required=true)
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
    label='Create Case Records'
    description='Creates new Case records and returns their details'
  )
  public static List<Response> createCaseMethod(List<Request> requests) {
    List<Response> results = new List<Response>();
    List<Case> casesToInsert = new List<Case>();

    // Build Case records
    for (Request req : requests) {
      Case c = new Case();
      c.Subject = req.subject;
      c.Description = req.description;
      c.Status = req.status;
      c.Priority = req.priority;
      c.Origin = req.origin;
      c.Type = req.type;
      casesToInsert.add(c);
    }

    if (casesToInsert.isEmpty()) {
      return results;
    }

    // Insert with partial success
    Database.SaveResult[] saveResults = Database.insert(casesToInsert, false);

    for (Integer i = 0; i < saveResults.size(); i++) {
      Response res = new Response();
      if (saveResults[i].isSuccess()) {
        Case c = casesToInsert[i];
        res.caseId = saveResults[i].getId();
        res.subject = c.Subject;
        res.description = c.Description;
        res.status = c.Status;
        res.priority = c.Priority;
        res.origin = c.Origin;
        res.type = c.Type;
        res.success = true;
        res.message = 'Case created successfully';
      } else {
        res.success = false;
        res.message = saveResults[i].getErrors()[0].getMessage();
      }
      results.add(res);
    }

    return results;
  }
}
