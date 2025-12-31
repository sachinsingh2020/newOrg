trigger ContactTrigger on Contact (before insert, after insert, before update, after update, before delete, after delete, after undelete) {
    if(Trigger.isAfter){
        
        if(Trigger.isInsert){
            ContactTriggerHandler.Count_Related_Contacts_Of_Account_And_Store_In_Custom_Field(Trigger.new);  
            ContactTriggerHandler.If_More_Than_75_Related_Contacts_Dead_Than_Mark_IsIntel_False(Trigger.new);
        }

        if(Trigger.isUpdate){
            ContactTriggerHandler.If_More_Than_75_Related_Contacts_Dead_Than_Mark_IsIntel_False(Trigger.new);
            ContactTriggerHandler.If_More_Than_75_Related_Contacts_Dead_Than_Mark_IsIntel_False(Trigger.old);
        }
        
        if(Trigger.isDelete){
            ContactTriggerHandler.If_More_Than_75_Related_Contacts_Dead_Than_Mark_IsIntel_False(Trigger.old);
        }
        
        if(Trigger.isUndelete){
            ContactTriggerHandler.If_More_Than_75_Related_Contacts_Dead_Than_Mark_IsIntel_False(Trigger.old);
        }
    }
    
    if(Trigger.isBefore){
        if(Trigger.isInsert){
            ContactTriggerHandler.On_Creation_Or_Updation_Email_Cannot_be_Equal_to_Other_Contacts_Email_On_Same_Account(Trigger.new);
            
        }
        
        if(Trigger.isUpdate){
            ContactTriggerHandler.On_Creation_Or_Updation_Email_Cannot_be_Equal_to_Other_Contacts_Email_On_Same_Account(Trigger.new);
            
        }
    }
  
}