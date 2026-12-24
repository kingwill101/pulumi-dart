import 'package:pulumi/pulumi.dart' as pulumi;

/// Recurrence Interval
enum RecurrenceInterval(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHour("Hour"),
  valueDay("Day");

  static RecurrenceInterval fromValue(String value) => switch (value) {
    "Hour" => .valueHour,
    "Day" => .valueDay,
    _ => throw ArgumentError('Unknown RecurrenceInterval value: $value'),
  };
}
