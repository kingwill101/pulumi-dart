import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Additional field semantics.
enum GoogleCloudDataplexV1SchemaSchemaFieldMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modeUnspecified("MODE_UNSPECIFIED"),
  required("REQUIRED"),
  nullable("NULLABLE"),
  repeated("REPEATED");

  static GoogleCloudDataplexV1SchemaSchemaFieldMode fromValue(String value) =>
      switch (value) {
        "MODE_UNSPECIFIED" => .modeUnspecified,
        "REQUIRED" => .required,
        "NULLABLE" => .nullable,
        "REPEATED" => .repeated,
        _ => throw ArgumentError(
          'Unknown GoogleCloudDataplexV1SchemaSchemaFieldMode value: $value',
        ),
      };
}
