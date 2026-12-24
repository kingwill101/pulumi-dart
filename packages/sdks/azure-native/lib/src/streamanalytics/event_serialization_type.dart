import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of serialization that the input or output uses. Required on PUT (CreateOrReplace) requests.
enum EventSerializationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCsv("Csv"),
  valueAvro("Avro"),
  valueJson("Json"),
  valueParquet("Parquet");

  static EventSerializationType fromValue(String value) => switch (value) {
    "Csv" => .valueCsv,
    "Avro" => .valueAvro,
    "Json" => .valueJson,
    "Parquet" => .valueParquet,
    _ => throw ArgumentError('Unknown EventSerializationType value: $value'),
  };
}
