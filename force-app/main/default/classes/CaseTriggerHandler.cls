public  class CaseTriggerHandler {
       public static void Update_Custom_Field_With_Most_Recent_Related_Case(List<Case>TriggerCaseList){

            Set<Id>conList = new Set<Id>();

            for(Case c: TriggerCaseList){
                if(c.ContactId!=null){
                    conList.add(c.ContactId);
                }
            }

            if(conList.isEmpty()){
                return;
            }

            List<Contact> contWithRelatedCases = [SELECT Id, (SELECT CreatedDate from Cases Order by CreatedDate desc Limit 1) from Contact where Id in :conList];


            List<Contact> finalContactList = new List<Contact>();

            for(Contact con: contWithRelatedCases){
                    if(con.Cases.size()>0){
                        Date getCreatedDate = con.Cases[0].CreatedDate.date();
                        con.LastCaseDate__c = getCreatedDate;
                        finalContactList.add(con);
                    }
            }

            // Database.update(finalContactList,false);
            if(!finalContactList.isEmpty()){
                update finalContactList;
            }

    }
}