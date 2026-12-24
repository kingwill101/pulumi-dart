import 'package:pulumi/pulumi.dart' as pulumi;

/// An indication of how the event should be mapped to OpenTelemetry.
enum EventObservabilityMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  log("Log");

  static EventObservabilityMode fromValue(String value) => switch (value) {
    "None" => .none,
    "Log" => .log,
    _ => throw ArgumentError('Unknown EventObservabilityMode value: $value'),
  };
}
