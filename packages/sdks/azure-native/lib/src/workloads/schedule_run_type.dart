import 'package:pulumi/pulumi.dart' as pulumi;

/// Frequency of the schedule operation of this policy.
enum ScheduleRunType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueDaily("Daily"),
  valueWeekly("Weekly"),
  valueHourly("Hourly");

  static ScheduleRunType fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "Daily" => .valueDaily,
    "Weekly" => .valueWeekly,
    "Hourly" => .valueHourly,
    _ => throw ArgumentError('Unknown ScheduleRunType value: $value'),
  };
}
