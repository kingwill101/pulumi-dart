import 'package:pulumi/pulumi.dart' as pulumi;

/// Metric Id on which the throttle limit should be set, MetricId can be discovered by hovering over Metric in the Metrics section of Event Hub Namespace inside Azure Portal
enum MetricId(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIncomingBytes("IncomingBytes"),
  valueOutgoingBytes("OutgoingBytes"),
  valueIncomingMessages("IncomingMessages"),
  valueOutgoingMessages("OutgoingMessages");

  static MetricId fromValue(String value) => switch (value) {
    "IncomingBytes" => .valueIncomingBytes,
    "OutgoingBytes" => .valueOutgoingBytes,
    "IncomingMessages" => .valueIncomingMessages,
    "OutgoingMessages" => .valueOutgoingMessages,
    _ => throw ArgumentError('Unknown MetricId value: $value'),
  };
}
