public without sharing class RequestAppObjectDataFetchController {
  /* ===================== FETCH METHODS ===================== */

  @AuraEnabled
  public static List<Leave__c> GetLeaveObjectData() {
    return [
      SELECT
        Id,
        Name,
        Employee_Email__c,
        Start_Date__c,
        End_Date__c,
        Leave_Type__c,
        Reason__c,
        Status__c
      FROM Leave__c
    ];
  }

  @AuraEnabled
  public static List<Work_From_Home__c> GetWFHObjectData() {
    return [
      SELECT Id, Name, Employee_Email__c, WFH_Date__c, Reason__c, Status__c
      FROM Work_From_Home__c
    ];
  }

  @AuraEnabled
  public static List<Laptop_Issue__c> GetLaptopIssueObjectData() {
    return [
      SELECT
        Id,
        Name,
        Employee_Email__c,
        Issue_Type__c,
        Issue_Description__c,
        Status__c
      FROM Laptop_Issue__c
    ];
  }

  /* ===================== UPDATE METHODS ===================== */

  @AuraEnabled
  public static void updateLeaveRequest(
    Id recordId,
    String employeeName,
    String employeeEmail,
    String leaveType,
    Date startDate,
    Date endDate,
    String reason
  ) {
    Leave__c leave = new Leave__c();
    leave.Id = recordId;

    if (employeeName != null) {
      leave.Name = employeeName;
    }
    if (employeeEmail != null) {
      leave.Employee_Email__c = employeeEmail;
    }
    if (leaveType != null) {
      leave.Leave_Type__c = leaveType;
    }
    if (startDate != null) {
      leave.Start_Date__c = startDate;
    }
    if (endDate != null) {
      leave.End_Date__c = endDate;
    }
    if (reason != null) {
      leave.Reason__c = reason;
    }

    update leave;
  }

  @AuraEnabled
  public static void updateWFHRequest(
    Id recordId,
    String employeeName,
    String employeeEmail,
    Date wfhDate,
    String reason
  ) {
    Work_From_Home__c wfh = new Work_From_Home__c();
    wfh.Id = recordId;

    if (employeeName != null) {
      wfh.Name = employeeName;
    }
    if (employeeEmail != null) {
      wfh.Employee_Email__c = employeeEmail;
    }
    if (wfhDate != null) {
      wfh.WFH_Date__c = wfhDate;
    }
    if (reason != null) {
      wfh.Reason__c = reason;
    }

    update wfh;
  }

  @AuraEnabled
  public static void updateLaptopIssue(
    Id recordId,
    String employeeName,
    String employeeEmail,
    String issueType,
    String issueDescription
  ) {
    Laptop_Issue__c issue = new Laptop_Issue__c();
    issue.Id = recordId;

    if (employeeName != null) {
      issue.Name = employeeName;
    }
    if (employeeEmail != null) {
      issue.Employee_Email__c = employeeEmail;
    }
    if (issueType != null) {
      issue.Issue_Type__c = issueType;
    }
    if (issueDescription != null) {
      issue.Issue_Description__c = issueDescription;
    }

    update issue;
  }
}
