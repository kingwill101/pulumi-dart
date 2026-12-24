import 'package:pulumi/pulumi.dart' as pulumi;

/// Retention schedule format for yearly retention policy.
enum RetentionScheduleFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueDaily("Daily"),
  valueWeekly("Weekly");

  static RetentionScheduleFormat fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "Daily" => .valueDaily,
    "Weekly" => .valueWeekly,
    _ => throw ArgumentError('Unknown RetentionScheduleFormat value: $value'),
  };
}
