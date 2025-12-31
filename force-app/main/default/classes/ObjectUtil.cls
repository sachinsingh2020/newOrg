public with sharing class ObjectUtil {
  @AuraEnabled(cacheable=true)
  public static List<String> getAllObjectNames() {
    Map<String, Schema.SObjectType> globalDescribe = Schema.getGlobalDescribe();
    List<String> objectNames = new List<String>();

    for (String objName : globalDescribe.keySet()) {
      Schema.DescribeSObjectResult describe = globalDescribe.get(objName)
        .getDescribe();
      if (
        describe.isQueryable() &&
        describe.isCreateable() &&
        describe.isUpdateable()
      ) {
        objectNames.add(objName);
      }
    }

    objectNames.sort();
    return objectNames;
  }

  @AuraEnabled(cacheable=true)
  public static List<String> getTheObjectFields(String objectName) {
    try {
      List<String> FieldsNameList = new List<String>();

      Schema.SObjectType objType = Schema.getGlobalDescribe().get(objectName);
      Map<String, Schema.SObjectField> fieldMap = objType.getDescribe()
        .fields.getMap();

      for (Schema.SObjectField field : fieldMap.values()) {
        FieldsNameList.add(field.getDescribe().getName());
      }

      return FieldsNameList;
    } catch (Exception e) {
      throw new AuraHandledException(e.getMessage());
    }
  }

  @AuraEnabled(cacheable=true)
  public static Object getTheObjectDetails(
    String objectName,
    List<String> listOfFields
  ) {
    try {
      String query =
        'SELECT ' +
        String.join(listOfFields, ',') +
        ' FROM ' +
        objectName;

      List<SObject> records = Database.query(query);
      return records;
    } catch (Exception e) {
      throw new AuraHandledException(e.getMessage());
    }
  }
}
