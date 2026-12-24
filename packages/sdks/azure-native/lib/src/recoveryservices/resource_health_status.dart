import 'package:pulumi/pulumi.dart' as pulumi;

/// Resource Health Status
enum ResourceHealthStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHealthy("Healthy"),
  valueTransientDegraded("TransientDegraded"),
  valuePersistentDegraded("PersistentDegraded"),
  valueTransientUnhealthy("TransientUnhealthy"),
  valuePersistentUnhealthy("PersistentUnhealthy"),
  valueInvalid("Invalid");

  static ResourceHealthStatus fromValue(String value) => switch (value) {
    "Healthy" => .valueHealthy,
    "TransientDegraded" => .valueTransientDegraded,
    "PersistentDegraded" => .valuePersistentDegraded,
    "TransientUnhealthy" => .valueTransientUnhealthy,
    "PersistentUnhealthy" => .valuePersistentUnhealthy,
    "Invalid" => .valueInvalid,
    _ => throw ArgumentError('Unknown ResourceHealthStatus value: $value'),
  };
}
