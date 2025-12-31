public class UpdateCaseAction {
  public class Request {
    @InvocableVariable(label='Case Id' required=true)
    public Id caseId;

    @InvocableVariable(label='Subject')
    public String subject = 'my subject';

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

    // Case Info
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
  }

  @invocableMethod(
    label='Update Case Details'
    description='update the case fields'
  )
  public static List<Response> UpdateCaseMethod(List<Request> requests) {
    List<Response> results = new List<Response>();

    Set<Id> caseIds = new Set<Id>();
    Map<Id, Request> caseRequstMap = new Map<Id, Request>();

    for (Request req : requests) {
      if (req.caseId != null) {
        caseIds.add(req.caseId);
        caseRequstMap.put(req.caseId, req);
      }
    }

    List<Case> caseList = [
      SELECT Id, Subject, Description, Status, Priority, Origin, Type
      FROM Case
      WHERE Id IN :caseIds
    ];

    for (Case c : caseList) {
      Request data = caseRequstMap.get(c.Id);

      if (data.subject != null && c.Subject != data.subject) {
        c.Subject = data.subject;
      }
      if (data.description != null && c.Description != data.description) {
        c.Description = data.description;
      }
      if (data.status != null && c.Status != data.status) {
        c.Status = data.status;
      }
      if (data.priority != null && c.Priority != data.priority) {
        c.Priority = data.priority;
      }
      if (data.origin != null && c.Origin != data.origin) {
        c.Origin = data.origin;
      }
      if (data.type != null && c.Type != data.type) {
        c.Type = data.type;
      }
    }

    update caseList;

    for (Case c : caseList) {
      Response res = new Response();
      res.caseId = c.Id;
      res.subject = c.Subject;
      res.description = c.Description;
      res.status = c.Status;
      res.priority = c.Priority;
      res.origin = c.Origin;
      res.type = c.Type;

      results.add(res);
    }

    return new List<Response>();
  }
}
