import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Most important inclusion of this column.
enum GoogleCloudDatacatalogV1ColumnSchemaHighestIndexingType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  indexingTypeUnspecified("INDEXING_TYPE_UNSPECIFIED"),
  indexingTypeNone("INDEXING_TYPE_NONE"),
  indexingTypeNonUnique("INDEXING_TYPE_NON_UNIQUE"),
  indexingTypeUnique("INDEXING_TYPE_UNIQUE"),
  indexingTypePrimaryKey("INDEXING_TYPE_PRIMARY_KEY");

  static GoogleCloudDatacatalogV1ColumnSchemaHighestIndexingType fromValue(
    String value,
  ) => switch (value) {
    "INDEXING_TYPE_UNSPECIFIED" => .indexingTypeUnspecified,
    "INDEXING_TYPE_NONE" => .indexingTypeNone,
    "INDEXING_TYPE_NON_UNIQUE" => .indexingTypeNonUnique,
    "INDEXING_TYPE_UNIQUE" => .indexingTypeUnique,
    "INDEXING_TYPE_PRIMARY_KEY" => .indexingTypePrimaryKey,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatacatalogV1ColumnSchemaHighestIndexingType value: $value',
    ),
  };
}
