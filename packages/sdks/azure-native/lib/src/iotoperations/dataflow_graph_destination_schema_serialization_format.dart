import 'package:pulumi/pulumi.dart' as pulumi;

/// The format of the output data.
enum DataflowGraphDestinationSchemaSerializationFormat(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  parquet("Parquet"),
  delta("Delta");

  static DataflowGraphDestinationSchemaSerializationFormat fromValue(
    String value,
  ) => switch (value) {
    "Parquet" => .parquet,
    "Delta" => .delta,
    _ => throw ArgumentError(
      'Unknown DataflowGraphDestinationSchemaSerializationFormat value: $value',
    ),
  };
}
