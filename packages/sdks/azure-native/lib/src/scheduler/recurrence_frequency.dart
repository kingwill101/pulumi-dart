import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the frequency of recurrence (second, minute, hour, day, week, month).
enum RecurrenceFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMinute("Minute"),
  valueHour("Hour"),
  valueDay("Day"),
  valueWeek("Week"),
  valueMonth("Month");

  static RecurrenceFrequency fromValue(String value) => switch (value) {
    "Minute" => .valueMinute,
    "Hour" => .valueHour,
    "Day" => .valueDay,
    "Week" => .valueWeek,
    "Month" => .valueMonth,
    _ => throw ArgumentError('Unknown RecurrenceFrequency value: $value'),
  };
}
