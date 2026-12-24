import 'package:pulumi/pulumi.dart' as pulumi;

/// The group type.
enum RecoveryPlanGroupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueShutdown("Shutdown"),
  valueBoot("Boot"),
  valueFailover("Failover");

  static RecoveryPlanGroupType fromValue(String value) => switch (value) {
    "Shutdown" => .valueShutdown,
    "Boot" => .valueBoot,
    "Failover" => .valueFailover,
    _ => throw ArgumentError('Unknown RecoveryPlanGroupType value: $value'),
  };
}
