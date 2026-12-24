import 'package:pulumi/pulumi.dart' as pulumi;

enum SecuritySettingPurgeDataTypesItem(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  purgeDataTypeUnspecified("PURGE_DATA_TYPE_UNSPECIFIED"),
  dialogflowHistory("DIALOGFLOW_HISTORY");

  static SecuritySettingPurgeDataTypesItem fromValue(String value) =>
      switch (value) {
        "PURGE_DATA_TYPE_UNSPECIFIED" => .purgeDataTypeUnspecified,
        "DIALOGFLOW_HISTORY" => .dialogflowHistory,
        _ => throw ArgumentError(
          'Unknown SecuritySettingPurgeDataTypesItem value: $value',
        ),
      };
}
