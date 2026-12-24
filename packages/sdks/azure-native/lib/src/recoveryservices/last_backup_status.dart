import 'package:pulumi/pulumi.dart' as pulumi;

/// Last backup operation status. Possible values: Healthy, Unhealthy.
enum LastBackupStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueHealthy("Healthy"),
  valueUnhealthy("Unhealthy"),
  valueIRPending("IRPending");

  static LastBackupStatus fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "Healthy" => .valueHealthy,
    "Unhealthy" => .valueUnhealthy,
    "IRPending" => .valueIRPending,
    _ => throw ArgumentError('Unknown LastBackupStatus value: $value'),
  };
}
