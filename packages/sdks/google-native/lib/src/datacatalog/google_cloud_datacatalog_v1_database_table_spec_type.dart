import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of this table.
enum GoogleCloudDatacatalogV1DatabaseTableSpecType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  tableTypeUnspecified("TABLE_TYPE_UNSPECIFIED"),
  native("NATIVE"),
  external("EXTERNAL");

  static GoogleCloudDatacatalogV1DatabaseTableSpecType fromValue(
    String value,
  ) => switch (value) {
    "TABLE_TYPE_UNSPECIFIED" => .tableTypeUnspecified,
    "NATIVE" => .native,
    "EXTERNAL" => .external,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatacatalogV1DatabaseTableSpecType value: $value',
    ),
  };
}
