public class OpportunityTriggerHandler {
    
    
    public static void updateAccountBasedOnOpportunityStageName(List<Opportunity> triggerOppList){
        
         if(TriggerHelper.isOpportunityUpdateRunning){
            return;
        }
        TriggerHelper.isOpportunityUpdateRunning = true;
        
         Set<Id> accIds = new Set<Id>();
    
        for(Opportunity opp:triggerOppList){
            if(opp.AccountId != null){
                accIds.add(opp.AccountId);
            }
        }
        
        if(accIds.isEmpty()){
            return;
        }
        
        Map<Id,List<Opportunity>> oppMap = new Map<Id,List<Opportunity>>();
        
        for (Opportunity opp : [
        SELECT Id, StageName, AccountId 
        FROM Opportunity 
        WHERE AccountId IN :accIds
        ]){
            if(!oppMap.containsKey(opp.AccountId)){
                oppMap.put(opp.AccountId,new List<Opportunity>());
            }
            
            oppMap.get(opp.AccountId).add(opp);
        }
        
        List<Account> finalAccountList = new List<Account>();
        
        for(Id accId:oppMap.keySet()){
            Boolean hasClosedWon = false;
            for(Opportunity opp: oppMap.get(accId)){
                if(opp.StageName == 'Closed Won'){
                    hasClosedWon = true;
                    break;
                }
            }
            
            Account acc = new Account(Id = accId);
            acc.Rating = hasClosedWon ? 'Hot' : 'Cold';
            finalAccountList.add(acc);
        }
        
        
        update finalAccountList;
        TriggerHelper.isOpportunityUpdateRunning = false;
    }
    
    public static void createTaskWhenNewOpportunity(List<Opportunity> triggerOppList){
        
        if(TriggerHelper.isOpportunityUpdateRunning){
            return;
        }
        TriggerHelper.isOpportunityUpdateRunning = true;
        
        	List<Task> taskList = new List<Task>();
            
            for(Opportunity opp:triggerOppList){
                if(opp.Amount >= 1000000 && opp.AccountId != null){
                    Task t = new Task();
                    Account acc = [SELECT Id, Name, OwnerId from Account where Id = :opp.AccountId];
                    t.OwnerId = acc.OwnerId;
                    t.Subject = 'Task Created Because Value is too high';
                    t.Priority = 'High';
                    t.Status = 'Not Started';
                    taskList.add(t);
                }
            }
            
            if(!taskList.isEmpty()){
                insert taskList;
            }
        
         TriggerHelper.isOpportunityUpdateRunning = false;
    }
    
    
    
    public static void Count_Related_Opportunities_Find_Total_And_Average_Amount_Related_To_Account_Store_In_Custom_Field(List<Opportunity> triggerOppList){
        
        if(TriggerHelper.isOpportunityUpdateRunning){
            return;
        }
        TriggerHelper.isOpportunityUpdateRunning = true;
        
        List<Id> accIds = new List<Id>();
        
        for(Opportunity opp:triggerOppList){
            if(opp.AccountId != null){
                accids.add(opp.AccountId);
            }
        }
        
        Map<Id,List<Opportunity>> idToRelatedOpportunity = new Map<Id,List<Opportunity>>();
        
        List<Account> accWithRelatedOpportunities = [SELECT Id,(SELECT Id,Amount from Opportunities) from Account];
        
        for(Account acc:accWithRelatedOpportunities){
            for(Opportunity opp: acc.Opportunities){
                if(!idToRelatedOpportunity.containsKey(acc.Id)){
                	idToRelatedOpportunity.put(acc.Id,new List<Opportunity>());
            	}
				
                idToRelatedOpportunity.get(acc.Id).add(opp);
            }
        }
        
        List<Account> FinalAccountList2 = new List<Account>();
        for(Id accId: idToRelatedOpportunity.keySet()){
            Integer Counter = 0;
            Decimal Amt = 0;
            
            for(Opportunity opp: idToRelatedOpportunity.get(accId)){
                Counter++;
                if(opp.Amount != null){
                    Amt += opp.Amount;
                }
            }
            Decimal AvgAmount = Amt/Counter;
            Account acc = new Account(Id=accId,Total_Amount_Opportunities__c=Amt,Avg_Amount_Opportunities__c = AvgAmount,Count_of_Opportunities__c = Counter);
            FinalAccountList2.add(acc);
        }
        
        if(!FinalAccountList2.isEmpty()){
            update FinalAccountList2;
        }
        
        TriggerHelper.isOpportunityUpdateRunning = false;
        
    }

    public static void Create_Product_When_Opportunity_Is_Inserted(List<Opportunity> TriggeredOpportnities){

        if (TriggeredOpportnities == null || TriggeredOpportnities.isEmpty()) return;

        Pricebook2 stdPb = [SELECT Id, IsActive FROM Pricebook2 WHERE IsStandard = true LIMIT 1];

        if (!stdPb.IsActive) {
            stdPb.IsActive = true;
            update stdPb;
        }

        List<Product2> productList = new List<Product2>();
        for(Opportunity opp: TriggeredOpportnities){
            String nameForProduct = 'Product Generated from Opportunity '+opp.Name + ' and Id '+ opp.Id;
            Product2 newProduct = new Product2(Name=nameForProduct);
            productList.add(newProduct);
        }
        insert productList;
        
        List<PricebookEntry> priceBookEntryList = new List<PricebookEntry>();
        for(Product2 prod: productList){
            PricebookEntry standardPrice = new PricebookEntry();
            standardPrice.Pricebook2Id = stdPb.Id;
            standardPrice.Product2Id = prod.Id;
            standardPrice.UnitPrice = 5999;
            standardPrice.IsActive = true;

            priceBookEntryList.add(standardPrice);
        }
        insert priceBookEntryList;


        List<Opportunity> finalOppList = new List<Opportunity>();
        for (Opportunity opp : TriggeredOpportnities) {
            if (opp.Pricebook2Id == null) {
                finalOppList.add(new Opportunity(
                    Id = opp.Id,
                    Pricebook2Id = stdPb.Id
                ));
            }
        }
        if (!finalOppList.isEmpty()) {
            update finalOppList;
        }


        List<OpportunityLineItem> opportunityLineItemList = new List<OpportunityLineItem>();
        for(Integer i=0;i<TriggeredOpportnities.size();i++){
            OpportunityLineItem newOppLineItem = new OpportunityLineItem();
            newOppLineItem.OpportunityId = TriggeredOpportnities[i].Id;
            newOppLineItem.PricebookEntryId = priceBookEntryList[i].Id;
            newOppLineItem.Product2Id = productList[i].Id;
            newOppLineItem.Quantity = 5;

            opportunityLineItemList.add(newOppLineItem);
        }

        insert opportunityLineItemList;
    
    }

    public static void Cant_Go_Back_To_Prospecting_Once_Updated(List<Opportunity>NewTriggeredOpportnities){
            
            for(integer i=0;i<NewTriggeredOpportnities.size();i++){
                if(NewTriggeredOpportnities[i].StageName == 'Prospecting'){
                    NewTriggeredOpportnities[i].StageName.addError('Can’t go back to the Prospecting Stage');
                }
                // sachin singh 
            }
    }

}