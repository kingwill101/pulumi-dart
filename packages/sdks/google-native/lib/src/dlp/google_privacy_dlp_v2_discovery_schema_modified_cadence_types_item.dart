import 'package:pulumi/pulumi.dart' as pulumi;

enum GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceTypesItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  schemaModificationUnspecified("SCHEMA_MODIFICATION_UNSPECIFIED"),
  schemaNewColumns("SCHEMA_NEW_COLUMNS"),
  schemaRemovedColumns("SCHEMA_REMOVED_COLUMNS");

  static GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceTypesItem fromValue(
    String value,
  ) => switch (value) {
    "SCHEMA_MODIFICATION_UNSPECIFIED" => .schemaModificationUnspecified,
    "SCHEMA_NEW_COLUMNS" => .schemaNewColumns,
    "SCHEMA_REMOVED_COLUMNS" => .schemaRemovedColumns,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2DiscoverySchemaModifiedCadenceTypesItem value: $value',
    ),
  };
}
