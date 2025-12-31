trigger AccountAfterInsert on Account (after insert) {
	/*
    List<Contact> contactsToInsert = new List<Contact>();
    List<Opportunity> oppsToInsert = new List<Opportunity>();
    
    for(Account Acc:Trigger.new){
        Contact c = new Contact();
        c.AccountId = acc.Id;
        c.FirstName = 'Auto Generated';
        c.LastName = String.valueOf(Math.floor(Math.random()*999)+1);
        c.Email = 'text@example.com';
        contactsToInsert.add(c);
        
        Opportunity o = new Opportunity();
        o.AccountId = acc.Id;   
        o.Name = acc.Name+ ' ' + String.valueOf(System.now());
        o.StageName = 'Prospecting'; 
        o.CloseDate = System.today().addMonths(1);
        o.Amount = 1000; 
        oppsToInsert.add(o);
    }
    
    if(!ContactsToInsert.isEmpty()){
        insert contactsToInsert;
    }
    
    if(!oppsToInsert.isEmpty()){
        insert oppsToInsert;
    }
    */
}