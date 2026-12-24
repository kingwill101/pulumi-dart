import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies when the suppression should be applied
enum SuppressionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAlways("Always"),
  valueOnce("Once"),
  valueDaily("Daily"),
  valueWeekly("Weekly"),
  valueMonthly("Monthly");

  static SuppressionType fromValue(String value) => switch (value) {
    "Always" => .valueAlways,
    "Once" => .valueOnce,
    "Daily" => .valueDaily,
    "Weekly" => .valueWeekly,
    "Monthly" => .valueMonthly,
    _ => throw ArgumentError('Unknown SuppressionType value: $value'),
  };
}
