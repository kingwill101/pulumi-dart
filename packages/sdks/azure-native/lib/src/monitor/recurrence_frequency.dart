import 'package:pulumi/pulumi.dart' as pulumi;

/// the recurrence frequency. How often the schedule profile should take effect. This value must be Week, meaning each week will have the same set of profiles. For example, to set a daily schedule, set **schedule** to every day of the week. The frequency property specifies that the schedule is repeated weekly.
enum RecurrenceFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueSecond("Second"),
  valueMinute("Minute"),
  valueHour("Hour"),
  valueDay("Day"),
  valueWeek("Week"),
  valueMonth("Month"),
  valueYear("Year");

  static RecurrenceFrequency fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Second" => .valueSecond,
    "Minute" => .valueMinute,
    "Hour" => .valueHour,
    "Day" => .valueDay,
    "Week" => .valueWeek,
    "Month" => .valueMonth,
    "Year" => .valueYear,
    _ => throw ArgumentError('Unknown RecurrenceFrequency value: $value'),
  };
}
