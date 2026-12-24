import 'package:pulumi/pulumi.dart' as pulumi;

/// Kafka acks. Can be all, one, or zero. No effect if the endpoint is used as a source.
enum DataflowEndpointKafkaAcks(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  zero("Zero"),
  one("One"),
  all("All");

  static DataflowEndpointKafkaAcks fromValue(String value) => switch (value) {
    "Zero" => .zero,
    "One" => .one,
    "All" => .all,
    _ => throw ArgumentError('Unknown DataflowEndpointKafkaAcks value: $value'),
  };
}
