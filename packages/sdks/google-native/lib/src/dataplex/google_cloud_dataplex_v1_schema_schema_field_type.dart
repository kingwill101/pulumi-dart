import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of field.
enum GoogleCloudDataplexV1SchemaSchemaFieldType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  boolean("BOOLEAN"),
  byte("BYTE"),
  int16("INT16"),
  int32("INT32"),
  int64("INT64"),
  float("FLOAT"),
  double_("DOUBLE"),
  decimal("DECIMAL"),
  string_("STRING"),
  binary("BINARY"),
  timestamp("TIMESTAMP"),
  date("DATE"),
  time("TIME"),
  record("RECORD"),
  null_("NULL");

  static GoogleCloudDataplexV1SchemaSchemaFieldType fromValue(String value) =>
      switch (value) {
        "TYPE_UNSPECIFIED" => .typeUnspecified,
        "BOOLEAN" => .boolean,
        "BYTE" => .byte,
        "INT16" => .int16,
        "INT32" => .int32,
        "INT64" => .int64,
        "FLOAT" => .float,
        "DOUBLE" => .double_,
        "DECIMAL" => .decimal,
        "STRING" => .string_,
        "BINARY" => .binary,
        "TIMESTAMP" => .timestamp,
        "DATE" => .date,
        "TIME" => .time,
        "RECORD" => .record,
        "NULL" => .null_,
        _ => throw ArgumentError(
          'Unknown GoogleCloudDataplexV1SchemaSchemaFieldType value: $value',
        ),
      };
}
