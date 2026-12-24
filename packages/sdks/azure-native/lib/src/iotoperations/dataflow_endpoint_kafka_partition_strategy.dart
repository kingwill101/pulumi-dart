import 'package:pulumi/pulumi.dart' as pulumi;

/// Partition handling strategy. Can be default or static. No effect if the endpoint is used as a source.
enum DataflowEndpointKafkaPartitionStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  static("Static"),
  topic("Topic"),
  property("Property");

  static DataflowEndpointKafkaPartitionStrategy fromValue(String value) =>
      switch (value) {
        "Default" => .default_,
        "Static" => .static,
        "Topic" => .topic,
        "Property" => .property,
        _ => throw ArgumentError(
          'Unknown DataflowEndpointKafkaPartitionStrategy value: $value',
        ),
      };
}
