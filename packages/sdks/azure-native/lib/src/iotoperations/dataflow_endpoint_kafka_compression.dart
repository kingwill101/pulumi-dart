import 'package:pulumi/pulumi.dart' as pulumi;

/// Compression. Can be none, gzip, lz4, or snappy. No effect if the endpoint is used as a source.
enum DataflowEndpointKafkaCompression(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  gzip("Gzip"),
  snappy("Snappy"),
  lz4("Lz4");

  static DataflowEndpointKafkaCompression fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "Gzip" => .gzip,
        "Snappy" => .snappy,
        "Lz4" => .lz4,
        _ => throw ArgumentError(
          'Unknown DataflowEndpointKafkaCompression value: $value',
        ),
      };
}
