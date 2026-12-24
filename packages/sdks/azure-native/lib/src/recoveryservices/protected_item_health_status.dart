import 'package:pulumi/pulumi.dart' as pulumi;

/// Health status of the backup item, evaluated based on last heartbeat received
enum ProtectedItemHealthStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueHealthy("Healthy"),
  valueUnhealthy("Unhealthy"),
  valueNotReachable("NotReachable"),
  valueIRPending("IRPending");

  static ProtectedItemHealthStatus fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "Healthy" => .valueHealthy,
    "Unhealthy" => .valueUnhealthy,
    "NotReachable" => .valueNotReachable,
    "IRPending" => .valueIRPending,
    _ => throw ArgumentError('Unknown ProtectedItemHealthStatus value: $value'),
  };
}
