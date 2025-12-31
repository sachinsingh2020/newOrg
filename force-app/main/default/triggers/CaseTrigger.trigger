trigger CaseTrigger on Case (before insert, after insert, before update, after update, before delete, after delete, after undelete) {
    if(Trigger.isAfter){
        if(Trigger.isInsert){
            CaseTriggerHandler.Update_Custom_Field_With_Most_Recent_Related_Case(Trigger.new);
        }

        if(Trigger.isUpdate){
            CaseTriggerHandler.Update_Custom_Field_With_Most_Recent_Related_Case(Trigger.new);
            CaseTriggerHandler.Update_Custom_Field_With_Most_Recent_Related_Case(Trigger.old);
        }

        if(Trigger.isDelete){
            CaseTriggerHandler.Update_Custom_Field_With_Most_Recent_Related_Case(Trigger.old);
        }

        if(Trigger.isUndelete){
            CaseTriggerHandler.Update_Custom_Field_With_Most_Recent_Related_Case(Trigger.new);
        }
    }
}