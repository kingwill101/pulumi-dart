import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the frequency of the schedule.
enum ScheduleFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  oneTime("OneTime"),
  day("Day"),
  hour("Hour"),
  week("Week"),
  month("Month"),
  minute("Minute");

  static ScheduleFrequency fromValue(String value) => switch (value) {
    "OneTime" => .oneTime,
    "Day" => .day,
    "Hour" => .hour,
    "Week" => .week,
    "Month" => .month,
    "Minute" => .minute,
    _ => throw ArgumentError('Unknown ScheduleFrequency value: $value'),
  };
}
