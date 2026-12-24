import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the recovery orchestration plan, which can be set during creation but cannot be changed afterward.
enum RecoveryPlanType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  regional("Regional"),
  zonal("Zonal");

  static RecoveryPlanType fromValue(String value) => switch (value) {
    "Regional" => .regional,
    "Zonal" => .zonal,
    _ => throw ArgumentError('Unknown RecoveryPlanType value: $value'),
  };
}
