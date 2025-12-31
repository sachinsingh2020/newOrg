public class AccountTriggerHandler {
    // sachin singh3
    
    public static void createNewOpportunityWhenIndustryAgriculture(List<Account> TriggeredAccounts){
        if(TriggerHelper.isAccountUpdateRunning) {
            return;
        }
        TriggerHelper.isAccountUpdateRunning = true;
        
        List<Opportunity> oppList = new List<Opportunity>();
         for(Account acc:TriggeredAccounts){
            if(acc.Industry != null &&  acc.Industry == 'Agriculture'){
                Opportunity opp = new Opportunity();
                opp.Name = 'New Triggered Opportunity '+String.valueOf(System.now());
                opp.CloseDate = System.today().addMonths(2);
                opp.StageName = 'Qualification';
                opp.Amount = 56000;
                opp.AccountId = acc.Id;
                
                oppList.add(opp);
            }
        }
        
        if(!oppList.isEmpty()){
            insert oppList;
        }
        
        TriggerHelper.isAccountUpdateRunning = false;
    }
    
    public static void updateRelatedPhoneFieldContactWhenAccountPhoneFieldUpdated(List<Account>NewTriggeredAccounts,List<Account>OldTriggeredAccounts){
        /*
        Set<Id> nonMatchingAccountsIds = new Set<Id>();
        
        for(Integer i = 0;i<NewTriggeredAccounts.size();i++){
            String oldNumber = OldTriggeredAccounts[i].Phone;
            String newNumber = NewTriggeredAccounts[i].Phone;
            if(oldNumber != newNumber){
                nonMatchingAccountsIds.add(NewTriggeredAccounts[i].Id);
            }
        }
        
        List<Contact> finalContactList = new List<Contact>();
      
            List<Account> fin = [SELECT Id, Phone, (SELECT Phone from Contacts) from Account where Id in :nonMatchingAccountsIds];
        
        for(Account acc:fin){
             for(Contact c:acc.Contacts){
                if(acc.Phone != null){
                    c.Phone = acc.Phone;
                	finalContactList.add(c);
                }
            }
        }
           
           
        
        if(!finalContactList.isEmpty()){
            update finalContactList;
        }
        */
        
        if (TriggerHelper.isAccountUpdateRunning) {
            return;
        }
        TriggerHelper.isAccountUpdateRunning = true;
        
        Set<Id> accIds = new Set<Id>();
        Map<Id,String> mapToPhone = new Map<Id,String>();
        
        for(Integer i=0;i<OldTriggeredAccounts.size();i++){
            String oldNumber = OldTriggeredAccounts[i].Phone;
            String newNumber = NewTriggeredAccounts[i].Phone;
            
            if(oldNumber != newNumber){
                accIds.add(NewTriggeredAccounts[i].Id);
                mapToPhone.put(NewTriggeredAccounts[i].Id,newNumber);
            }
        }
        
        List<Contact> contactList = [SELECT Id, AccountId, Phone from Contact where AccountId in :accIds];
        
        for(Contact con:contactList){
            con.Phone = mapToPhone.get(con.AccountId);
        }
        
        if(!contactList.isEmpty()){
            update contactList;
        }
        
        TriggerHelper.isAccountUpdateRunning = false;
        
    }

   public static void Prevent_The_Deletion_Of_Account_Record_That_Have_Related_Opportunities(List<Account>TriggeredAccounts){
       Set<Id>accId = new Set<Id>();
       
       for(Account acc: TriggeredAccounts){
           accId.add(acc.Id);
        }   
        
        List<Account> accWithRelatedOpp = new List<Account>();
        accWithRelatedOpp = [SELECT Id,(SELECT Id,Name from Opportunities) from Account where Id in :accId];

        Map<Id,List<Opportunity>> accIdToOppMap = new Map<Id,List<Opportunity>>();

        for(Account acc: accWithRelatedOpp){
            accIdToOppMap.put(acc.Id,acc.Opportunities);
        }

        for(Account acc:TriggeredAccounts){
            if(accIdToOppMap.get(acc.Id).size()>0){
                String str = 'You Cannot Delete '+acc.Name + ' With Account Id: '+ acc.Id + ' Because it has related Opportunities';
                acc.addError(str);
            }
        }  
   }
}