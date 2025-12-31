public class ContactTriggerHandler {
    public static void Count_Related_Contacts_Of_Account_And_Store_In_Custom_Field(List<Contact> TriggerContactList){
        
         if(TriggerHelper.isContactUpdateRunning){
            return;
        }
        TriggerHelper.isContactUpdateRunning = true;
        
         Set<Id> accIds = new Set<Id>();
    
        for(Contact con:TriggerContactList){
            if(con.AccountId !=null){
                accIds.add(con.AccountId);
            }	
        }
        
        if(!accIds.isEmpty()){
            
            List<Account> accList = 
                [SELECT Id, Related_Contact_Count__c 
                 from Account
                 where Id in :accIds];
            
            Map<Id,Account> accMap = new Map<Id,Account>(accList);
            
            for(Contact con:TriggerContactList){
                if(con.AccountId!=null && accMap.containsKey(con.AccountId)){
                    Account acc = accMap.get(con.AccountId);
                    
                    if(acc.Related_Contact_Count__c == null){
                        acc.Related_Contact_Count__c = 0;
                    }
                    
                    acc.Related_Contact_Count__c++;
                }
            }
            
            update accMap.values();
        }
        TriggerHelper.isContactUpdateRunning = false;
    }
    
   public static void On_Creation_Or_Updation_Email_Cannot_be_Equal_to_Other_Contacts_Email_On_Same_Account(List<Contact> TriggerContactList){
    
    Set<Id> accIds = new Set<Id>();
    Set<Id> triggerContactIds = new Set<Id>();

    for(Contact c : TriggerContactList){
        if(c.AccountId != null){
            accIds.add(c.AccountId);
            triggerContactIds.add(c.Id);
        }
    }
    
    Map<Id, Set<String>> idToContactMap = new Map<Id, Set<String>>();
    
    // Fetch existing contacts (excluding the same trigger records)
    List<Account> accWithRelatedContacts = [
        SELECT Id, (SELECT Id, Email FROM Contacts WHERE Email != null) 
        FROM Account 
        WHERE Id IN :accIds
    ];
    
    for(Account acc : accWithRelatedContacts){
        for(Contact c : acc.Contacts){
            if(acc.Id != null && c.Email != null &&
               !triggerContactIds.contains(c.Id)){ 
                   
                if(!idToContactMap.containsKey(acc.Id)){
                    idToContactMap.put(acc.Id, new Set<String>());
                }
                idToContactMap.get(acc.Id).add(c.Email);
            }
        }
    }
    

    for(Contact c : TriggerContactList){
        if(c.AccountId != null && c.Email != null &&
           idToContactMap.containsKey(c.AccountId) &&
           idToContactMap.get(c.AccountId).contains(c.Email)){
            
            c.Email.addError('Email Already Exist in other contact of same Related Account');
        }
    }
}


    public static void If_More_Than_75_Related_Contacts_Dead_Than_Mark_IsIntel_False(List<Contact>TriggerContactList ){
        Set<Id> accIds  = new Set<Id>();

        for(Contact c:TriggerContactList){
            if(c.AccountId!=null){
                accIds.add(c.AccountId);
            }
        }
        List<Account>finalAccList = new List<Account>();

        for(Account acc: [SELECT Id,Name,Is_Intel__c, (SELECT   Is_Dead__c from Contacts) from Account where Id in :accIds]){
            Decimal countContactIsDead = 0;
            Decimal totalContact = 0;

            for(Contact c: acc.Contacts){
                
                if(c.Is_Dead__c){
                    countContactIsDead++;
                }
                totalContact++;

            }

            Decimal findDeadPercentage = (countContactIsDead/totalContact)*100;
            if(findDeadPercentage > 75){
                acc.Is_Intel__c  = false;
            }else {
                acc.Is_Intel__c = true;
            }
    
            finalAccList.add(acc);
        }

        Database.update(finalAccList,false);
    }

 
}