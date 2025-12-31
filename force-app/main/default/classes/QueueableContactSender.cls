public class QueueableContactSender implements Queueable, Database.AllowsCallouts {
    private List<Contact> contactList;
    private static Boolean hasRun = false;
    
    public QueueableContactSender(List<Contact> contactList) {
        this.contactList = contactList;
    }
    
    public void execute(QueueableContext context) {
        if (hasRun) {
            System.debug('⚠️ Already executed once — skipping to avoid recursion');
            return;
        }
        hasRun = true; // Prevent recursion

        for (Contact con : contactList) {
            try {
                // Prepare the body
                Map<String, Object> body = new Map<String, Object>{
                    'FirstName' => con.FirstName,
                    'LastName'  => con.LastName,
                    'Email'     => con.Email,
                    'Phone'     => con.Phone,
                    'AccountId' => con.AccountId
                };
                String jsonBody = JSON.serialize(body);
                
                // Prepare the HTTP request
                HttpRequest req = new HttpRequest();
                req.setEndpoint('callout:Connection_renew/services/data/v65.0/sobjects/Contact');
                req.setMethod('POST');
                req.setHeader('Content-Type', 'application/json');
                req.setBody(jsonBody);
                
                // Execute callout
                Http http = new Http();
                HTTPResponse res = http.send(req);
                
                // Log success or failure
                if (res.getStatusCode() == 201 || res.getStatusCode() == 200) {
                    System.debug('✅ Contact sent successfully: ' + con.FirstName + ' ' + con.LastName);
                    System.debug('Response Body: ' + res.getBody());
                } else {
                    System.debug('⚠️ Failed to send contact: ' + con.FirstName + ' ' + con.LastName);
                    System.debug('Status Code: ' + res.getStatusCode());
                    System.debug('Response: ' + res.getBody());
                }
            } catch (CalloutException ce) {
                System.debug('❌ Callout failed for Contact: ' + con.FirstName + ' ' + con.LastName + 
                             ' | Message: ' + ce.getMessage());
            } catch (Exception e) {
                System.debug('❌ Unexpected error for Contact: ' + con.FirstName + ' ' + con.LastName + 
                             ' | Message: ' + e.getMessage());
            }
        }
    }
}