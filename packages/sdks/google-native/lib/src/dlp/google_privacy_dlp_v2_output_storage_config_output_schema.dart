import 'package:pulumi/pulumi.dart' as pulumi;

/// Schema used for writing the findings for Inspect jobs. This field is only used for Inspect and must be unspecified for Risk jobs. Columns are derived from the `Finding` object. If appending to an existing table, any columns from the predefined schema that are missing will be added. No columns in the existing table will be deleted. If unspecified, then all available columns will be used for a new table or an (existing) table with no schema, and no changes will be made to an existing table that has a schema. Only for use with external storage.
enum GooglePrivacyDlpV2OutputStorageConfigOutputSchema(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  outputSchemaUnspecified("OUTPUT_SCHEMA_UNSPECIFIED"),
  basicColumns("BASIC_COLUMNS"),
  gcsColumns("GCS_COLUMNS"),
  datastoreColumns("DATASTORE_COLUMNS"),
  bigQueryColumns("BIG_QUERY_COLUMNS"),
  allColumns("ALL_COLUMNS");

  static GooglePrivacyDlpV2OutputStorageConfigOutputSchema fromValue(
    String value,
  ) => switch (value) {
    "OUTPUT_SCHEMA_UNSPECIFIED" => .outputSchemaUnspecified,
    "BASIC_COLUMNS" => .basicColumns,
    "GCS_COLUMNS" => .gcsColumns,
    "DATASTORE_COLUMNS" => .datastoreColumns,
    "BIG_QUERY_COLUMNS" => .bigQueryColumns,
    "ALL_COLUMNS" => .allColumns,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2OutputStorageConfigOutputSchema value: $value',
    ),
  };
}
