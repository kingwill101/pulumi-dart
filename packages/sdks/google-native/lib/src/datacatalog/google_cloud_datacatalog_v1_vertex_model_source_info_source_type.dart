import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the model source.
enum GoogleCloudDatacatalogV1VertexModelSourceInfoSourceType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modelSourceTypeUnspecified("MODEL_SOURCE_TYPE_UNSPECIFIED"),
  automl("AUTOML"),
  custom("CUSTOM"),
  bqml("BQML"),
  modelGarden("MODEL_GARDEN");

  static GoogleCloudDatacatalogV1VertexModelSourceInfoSourceType fromValue(
    String value,
  ) => switch (value) {
    "MODEL_SOURCE_TYPE_UNSPECIFIED" => .modelSourceTypeUnspecified,
    "AUTOML" => .automl,
    "CUSTOM" => .custom,
    "BQML" => .bqml,
    "MODEL_GARDEN" => .modelGarden,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDatacatalogV1VertexModelSourceInfoSourceType value: $value',
    ),
  };
}
