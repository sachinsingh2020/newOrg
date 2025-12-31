List<String> fieldNames = new List<String>();
fieldNames.add('Id');
fieldNames.add('Name');
List<Map<String, Object>> newObj = ObjectUtil.getTheObjectDetails(
  'Account',
  fieldNames
);

System.debug('sachin singh');
System.debug(newObj);
