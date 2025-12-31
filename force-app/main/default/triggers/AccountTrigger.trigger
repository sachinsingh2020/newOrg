trigger AccountTrigger on Account (before insert, after insert, before update, after update, before delete, after delete, after undelete) {
    
    if(Trigger.isAfter){
         if(Trigger.isUpdate){
        AccountTriggerHandler.updateRelatedPhoneFieldContactWhenAccountPhoneFieldUpdated(Trigger.new,Trigger.old);
        AccountTriggerHandler.createNewOpportunityWhenIndustryAgriculture(Trigger.new);

    }
    
        if(Trigger.isInsert){
            AccountTriggerHandler.createNewOpportunityWhenIndustryAgriculture(Trigger.new);
        }
    }

    if(Trigger.isBefore){
        if(Trigger.isDelete){
            AccountTriggerHandler.Prevent_The_Deletion_Of_Account_Record_That_Have_Related_Opportunities(Trigger.old);
        }
    }


   
}