import 'package:pulumi/pulumi.dart' as pulumi;

/// The fabric location.
enum RecoveryPlanActionLocation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrimary("Primary"),
  valueRecovery("Recovery");

  static RecoveryPlanActionLocation fromValue(String value) => switch (value) {
    "Primary" => .valuePrimary,
    "Recovery" => .valueRecovery,
    _ => throw ArgumentError(
      'Unknown RecoveryPlanActionLocation value: $value',
    ),
  };
}
