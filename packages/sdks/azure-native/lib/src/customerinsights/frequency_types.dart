import 'package:pulumi/pulumi.dart' as pulumi;

/// The frequency to update.
enum FrequencyTypes(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMinute("Minute"),
  valueHour("Hour"),
  valueDay("Day"),
  valueWeek("Week"),
  valueMonth("Month");

  static FrequencyTypes fromValue(String value) => switch (value) {
    "Minute" => .valueMinute,
    "Hour" => .valueHour,
    "Day" => .valueDay,
    "Week" => .valueWeek,
    "Month" => .valueMonth,
    _ => throw ArgumentError('Unknown FrequencyTypes value: $value'),
  };
}
