import 'package:pulumi/pulumi.dart' as pulumi;

/// Output serialization format.
enum DataflowGraphConnectionSchemaSerializationFormat(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  delta("Delta"),
  json("Json"),
  parquet("Parquet"),
  avro("Avro");

  static DataflowGraphConnectionSchemaSerializationFormat fromValue(
    String value,
  ) => switch (value) {
    "Delta" => .delta,
    "Json" => .json,
    "Parquet" => .parquet,
    "Avro" => .avro,
    _ => throw ArgumentError(
      'Unknown DataflowGraphConnectionSchemaSerializationFormat value: $value',
    ),
  };
}
