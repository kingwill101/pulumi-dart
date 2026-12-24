import 'package:pulumi/pulumi.dart' as pulumi;

enum GooglePrivacyDlpV2DiscoveryTableModifiedCadenceTypesItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  tableModificationUnspecified("TABLE_MODIFICATION_UNSPECIFIED"),
  tableModifiedTimestamp("TABLE_MODIFIED_TIMESTAMP");

  static GooglePrivacyDlpV2DiscoveryTableModifiedCadenceTypesItem fromValue(
    String value,
  ) => switch (value) {
    "TABLE_MODIFICATION_UNSPECIFIED" => .tableModificationUnspecified,
    "TABLE_MODIFIED_TIMESTAMP" => .tableModifiedTimestamp,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2DiscoveryTableModifiedCadenceTypesItem value: $value',
    ),
  };
}
