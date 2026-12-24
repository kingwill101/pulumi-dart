import 'package:pulumi/pulumi.dart' as pulumi;

/// The schema file format along JSON data files.
enum JsonFileFormatSchemaFileFormatDatastreamV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  schemaFileFormatUnspecified("SCHEMA_FILE_FORMAT_UNSPECIFIED"),
  noSchemaFile("NO_SCHEMA_FILE"),
  avroSchemaFile("AVRO_SCHEMA_FILE");

  static JsonFileFormatSchemaFileFormatDatastreamV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "SCHEMA_FILE_FORMAT_UNSPECIFIED" => .schemaFileFormatUnspecified,
    "NO_SCHEMA_FILE" => .noSchemaFile,
    "AVRO_SCHEMA_FILE" => .avroSchemaFile,
    _ => throw ArgumentError(
      'Unknown JsonFileFormatSchemaFileFormatDatastreamV1alpha1 value: $value',
    ),
  };
}
