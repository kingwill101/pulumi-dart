import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] The frequency to trigger schedule.
enum ComputeRecurrenceFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  minute("Minute"),
  hour("Hour"),
  day("Day"),
  week("Week"),
  month("Month");

  static ComputeRecurrenceFrequency fromValue(String value) => switch (value) {
    "Minute" => .minute,
    "Hour" => .hour,
    "Day" => .day,
    "Week" => .week,
    "Month" => .month,
    _ => throw ArgumentError(
      'Unknown ComputeRecurrenceFrequency value: $value',
    ),
  };
}
