import 'package:pulumi/pulumi.dart' as pulumi;

/// The compression to use for kafka messages.
enum KafkaMessageCompressionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("none"),
  gzip("gzip"),
  snappy("snappy"),
  lz4("lz4");

  static KafkaMessageCompressionType fromValue(String value) => switch (value) {
    "none" => .none,
    "gzip" => .gzip,
    "snappy" => .snappy,
    "lz4" => .lz4,
    _ => throw ArgumentError(
      'Unknown KafkaMessageCompressionType value: $value',
    ),
  };
}
