import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum TargetHealthStateEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  draining("draining"),
  healthy("healthy"),
  initial("initial"),
  unavailable("unavailable"),
  unhealthy("unhealthy"),
  unhealthyDraining("unhealthy.draining"),
  unused("unused");

  static TargetHealthStateEnum fromValue(String value) => switch (value) {
    "draining" => .draining,
    "healthy" => .healthy,
    "initial" => .initial,
    "unavailable" => .unavailable,
    "unhealthy" => .unhealthy,
    "unhealthy.draining" => .unhealthyDraining,
    "unused" => .unused,
    _ => throw ArgumentError('Unknown TargetHealthStateEnum value: $value'),
  };
}
