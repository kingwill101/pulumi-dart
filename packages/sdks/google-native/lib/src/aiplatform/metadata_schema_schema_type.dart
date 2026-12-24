import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the MetadataSchema. This is a property that identifies which metadata types will use the MetadataSchema.
enum MetadataSchemaSchemaType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  metadataSchemaTypeUnspecified("METADATA_SCHEMA_TYPE_UNSPECIFIED"),
  artifactType("ARTIFACT_TYPE"),
  executionType("EXECUTION_TYPE"),
  contextType("CONTEXT_TYPE");

  static MetadataSchemaSchemaType fromValue(String value) => switch (value) {
    "METADATA_SCHEMA_TYPE_UNSPECIFIED" => .metadataSchemaTypeUnspecified,
    "ARTIFACT_TYPE" => .artifactType,
    "EXECUTION_TYPE" => .executionType,
    "CONTEXT_TYPE" => .contextType,
    _ => throw ArgumentError('Unknown MetadataSchemaSchemaType value: $value'),
  };
}
