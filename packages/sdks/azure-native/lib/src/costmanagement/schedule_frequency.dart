import 'package:pulumi/pulumi.dart' as pulumi;

/// Frequency of the schedule.
enum ScheduleFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  daily("Daily"),
  weekly("Weekly"),
  monthly("Monthly");

  static ScheduleFrequency fromValue(String value) => switch (value) {
    "Daily" => .daily,
    "Weekly" => .weekly,
    "Monthly" => .monthly,
    _ => throw ArgumentError('Unknown ScheduleFrequency value: $value'),
  };
}
