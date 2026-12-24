import 'package:pulumi/pulumi.dart' as pulumi;

enum GooglePrivacyDlpV2BigQueryTableTypesTypesItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  bigQueryTableTypeUnspecified("BIG_QUERY_TABLE_TYPE_UNSPECIFIED"),
  bigQueryTableTypeTable("BIG_QUERY_TABLE_TYPE_TABLE"),
  bigQueryTableTypeExternalBigLake("BIG_QUERY_TABLE_TYPE_EXTERNAL_BIG_LAKE");

  static GooglePrivacyDlpV2BigQueryTableTypesTypesItem fromValue(
    String value,
  ) => switch (value) {
    "BIG_QUERY_TABLE_TYPE_UNSPECIFIED" => .bigQueryTableTypeUnspecified,
    "BIG_QUERY_TABLE_TYPE_TABLE" => .bigQueryTableTypeTable,
    "BIG_QUERY_TABLE_TYPE_EXTERNAL_BIG_LAKE" =>
      .bigQueryTableTypeExternalBigLake,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2BigQueryTableTypesTypesItem value: $value',
    ),
  };
}
