import 'package:pulumi/pulumi.dart' as pulumi;

/// Looker specific column type of this column.
enum GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpecType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  lookerColumnTypeUnspecified("LOOKER_COLUMN_TYPE_UNSPECIFIED"),
  dimension("DIMENSION"),
  dimensionGroup("DIMENSION_GROUP"),
  filter("FILTER"),
  measure("MEASURE"),
  parameter("PARAMETER");

  static GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpecType fromValue(
    String value,
  ) => switch (value) {
    "LOOKER_COLUMN_TYPE_UNSPECIFIED" => .lookerColumnTypeUnspecified,
    "DIMENSION" => .dimension,
    "DIMENSION_GROUP" => .dimensionGroup,
    "FILTER" => .filter,
    "MEASURE" => .measure,
    "PARAMETER" => .parameter,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatacatalogV1ColumnSchemaLookerColumnSpecType value: $value',
    ),
  };
}
