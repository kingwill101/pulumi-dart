import 'package:pulumi/pulumi.dart' as pulumi;

/// The partition strategy to use for Kafka.
enum KafkaPartitionStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("default"),
  static("static"),
  topic("topic"),
  property("property");

  static KafkaPartitionStrategy fromValue(String value) => switch (value) {
    "default" => .default_,
    "static" => .static,
    "topic" => .topic,
    "property" => .property,
    _ => throw ArgumentError('Unknown KafkaPartitionStrategy value: $value'),
  };
}
