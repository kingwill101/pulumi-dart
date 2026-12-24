import 'package:pulumi/pulumi.dart' as pulumi;

/// The role of the SQL managed instance in this failover group.
enum InstanceFailoverGroupRole(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrimary("primary"),
  valueSecondary("secondary"),
  valueForcePrimaryAllowDataLoss("force-primary-allow-data-loss"),
  valueForceSecondary("force-secondary");

  static InstanceFailoverGroupRole fromValue(String value) => switch (value) {
    "primary" => .valuePrimary,
    "secondary" => .valueSecondary,
    "force-primary-allow-data-loss" => .valueForcePrimaryAllowDataLoss,
    "force-secondary" => .valueForceSecondary,
    _ => throw ArgumentError('Unknown InstanceFailoverGroupRole value: $value'),
  };
}
