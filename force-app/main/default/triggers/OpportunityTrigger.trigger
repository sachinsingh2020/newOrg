trigger OpportunityTrigger on Opportunity (before insert, after insert, before update, after update, before delete, after delete, after undelete) {
    if(Trigger.isAfter){
        
        if(Trigger.isInsert){
            OpportunityTriggerHandler.updateAccountBasedOnOpportunityStageName(Trigger.new);
            OpportunityTriggerHandler.createTaskWhenNewOpportunity(Trigger.new);
            OpportunityTriggerHandler.Count_Related_Opportunities_Find_Total_And_Average_Amount_Related_To_Account_Store_In_Custom_Field(Trigger.new);
            OpportunityTriggerHandler.Create_Product_When_Opportunity_Is_Inserted(Trigger.new);
        }
        
        if(Trigger.isUpdate){
            OpportunityTriggerHandler.updateAccountBasedOnOpportunityStageName(Trigger.new);
            OpportunityTriggerHandler.Count_Related_Opportunities_Find_Total_And_Average_Amount_Related_To_Account_Store_In_Custom_Field(Trigger.new);
            OpportunityTriggerHandler.Count_Related_Opportunities_Find_Total_And_Average_Amount_Related_To_Account_Store_In_Custom_Field(Trigger.old);
        }
        
        if(Trigger.isDelete){
            OpportunityTriggerHandler.Count_Related_Opportunities_Find_Total_And_Average_Amount_Related_To_Account_Store_In_Custom_Field(Trigger.old);
        } 
        
        
        if(Trigger.isUndelete){
            OpportunityTriggerHandler.Count_Related_Opportunities_Find_Total_And_Average_Amount_Related_To_Account_Store_In_Custom_Field(Trigger.new);
        }
    }

    if(Trigger.isBefore){
        if(Trigger.isUpdate){
            OpportunityTriggerHandler.Cant_Go_Back_To_Prospecting_Once_Updated(Trigger.new);
        }
    }
}