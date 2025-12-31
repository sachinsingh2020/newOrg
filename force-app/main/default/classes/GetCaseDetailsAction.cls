public class GetCaseDetailsAction {
    public class Request{
        @invocableVariable(label='Case Id' required=true)
        public Id caseId;
    }
    
    public class Response{
        @invocableVariable(label='Case Id')
        public Id caseId;
        
        @invocableVariable(label='Status')
        public String status;
        
        @invocableVariable(label='Case Origin')
        public String origin;
        
        @invocableVariable(label='Priority')
        public String priority;
        
        @invocableVariable(label='Subject')
        public String subject;
        
        @invocableVariable(label='Description')
        public String description;
    }
    
    @invocableMethod(label='Get Case Details' description='Fetches Case Details by Case Id')
    public static List<Response> getCaseDetails(List<Request>requests){
        List<Response> results = new List<Response>();
        
        Set<Id> caseIds = new Set<Id>();
        for(Request req: requests){
            if(req.caseId !=null){
                caseIds.add(req.caseId);
            }
        }
        
        List<Case> caseList = [SELECT Id, Status, Origin, Priority, Subject, Description from Case where Id in :caseIds];
        
        for(Case c:caseList){
            Response newResObj = new Response();
            newResObj.caseId = c.Id;
            newResObj.status = c.Status;
            newResObj.origin = c.Origin;
            newResObj.priority = c.Priority;
            newResObj.subject = c.Subject;
            newResObj.description = c.Description;
            
            results.add(newResObj);
        }
        
        return results;
    }
}