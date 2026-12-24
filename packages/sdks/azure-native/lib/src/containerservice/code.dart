import 'package:pulumi/pulumi.dart' as pulumi;

/// Tells whether the cluster is Running or Stopped
enum Code(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRunning("Running"),
  valueStopped("Stopped");

  static Code fromValue(String value) => switch (value) {
    "Running" => .valueRunning,
    "Stopped" => .valueStopped,
    _ => throw ArgumentError('Unknown Code value: $value'),
  };
}
