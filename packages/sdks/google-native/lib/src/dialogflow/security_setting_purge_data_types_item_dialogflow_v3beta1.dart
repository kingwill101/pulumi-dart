import 'package:pulumi/pulumi.dart' as pulumi;

enum SecuritySettingPurgeDataTypesItemDialogflowV3beta1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  purgeDataTypeUnspecified("PURGE_DATA_TYPE_UNSPECIFIED"),
  dialogflowHistory("DIALOGFLOW_HISTORY");

  static SecuritySettingPurgeDataTypesItemDialogflowV3beta1 fromValue(
    String value,
  ) => switch (value) {
    "PURGE_DATA_TYPE_UNSPECIFIED" => .purgeDataTypeUnspecified,
    "DIALOGFLOW_HISTORY" => .dialogflowHistory,
    _ => throw ArgumentError(
      'Unknown SecuritySettingPurgeDataTypesItemDialogflowV3beta1 value: $value',
    ),
  };
}
