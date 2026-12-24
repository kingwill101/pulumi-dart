import 'package:pulumi/pulumi.dart' as pulumi;

/// The frequency.
enum RecurrenceFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  minute("Minute"),
  hour("Hour"),
  day("Day"),
  week("Week"),
  month("Month"),
  year("Year");

  static RecurrenceFrequency fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Minute" => .minute,
    "Hour" => .hour,
    "Day" => .day,
    "Week" => .week,
    "Month" => .month,
    "Year" => .year,
    _ => throw ArgumentError('Unknown RecurrenceFrequency value: $value'),
  };
}
