import 'package:pulumi/pulumi.dart' as pulumi;

/// Serialization format. Optional; defaults to JSON. Allowed value JSON Schema/draft-7, Parquet. Default: Json
enum TransformationSerializationFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  delta("Delta"),
  json("Json"),
  parquet("Parquet");

  static TransformationSerializationFormat fromValue(String value) =>
      switch (value) {
        "Delta" => .delta,
        "Json" => .json,
        "Parquet" => .parquet,
        _ => throw ArgumentError(
          'Unknown TransformationSerializationFormat value: $value',
        ),
      };
}
