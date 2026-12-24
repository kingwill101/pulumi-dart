import 'package:pulumi/pulumi.dart' as pulumi;

/// The frequency.
enum RecurrenceFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueSecond("Second"),
  valueMinute("Minute"),
  valueHour("Hour"),
  valueDay("Day"),
  valueWeek("Week"),
  valueMonth("Month"),
  valueYear("Year");

  static RecurrenceFrequency fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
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
