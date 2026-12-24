import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The frequency to trigger schedule.
enum RecurrenceFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  minute("Minute"),
  hour("Hour"),
  day("Day"),
  week("Week"),
  month("Month");

  static RecurrenceFrequency fromValue(String value) => switch (value) {
    "Minute" => .minute,
    "Hour" => .hour,
    "Day" => .day,
    "Week" => .week,
    "Month" => .month,
    _ => throw ArgumentError('Unknown RecurrenceFrequency value: $value'),
  };
}
