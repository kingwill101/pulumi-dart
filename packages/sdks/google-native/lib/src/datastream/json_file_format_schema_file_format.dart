import 'package:pulumi/pulumi.dart' as pulumi;

/// The schema file format along JSON data files.
enum JsonFileFormatSchemaFileFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  schemaFileFormatUnspecified("SCHEMA_FILE_FORMAT_UNSPECIFIED"),
  noSchemaFile("NO_SCHEMA_FILE"),
  avroSchemaFile("AVRO_SCHEMA_FILE");

  static JsonFileFormatSchemaFileFormat fromValue(String value) =>
      switch (value) {
        "SCHEMA_FILE_FORMAT_UNSPECIFIED" => .schemaFileFormatUnspecified,
        "NO_SCHEMA_FILE" => .noSchemaFile,
        "AVRO_SCHEMA_FILE" => .avroSchemaFile,
        _ => throw ArgumentError(
          'Unknown JsonFileFormatSchemaFileFormat value: $value',
        ),
      };
}
