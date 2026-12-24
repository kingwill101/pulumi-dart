import 'package:pulumi/pulumi.dart' as pulumi;

/// An indication of how the data point should be mapped to OpenTelemetry.
enum DataPointObservabilityMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  counter("Counter"),
  gauge("Gauge"),
  histogram("Histogram"),
  log("Log");

  static DataPointObservabilityMode fromValue(String value) => switch (value) {
    "None" => .none,
    "Counter" => .counter,
    "Gauge" => .gauge,
    "Histogram" => .histogram,
    "Log" => .log,
    _ => throw ArgumentError(
      'Unknown DataPointObservabilityMode value: $value',
    ),
  };
}
