import 'package:pulumi/pulumi.dart' as pulumi;

/// The frequency of the recurrence.
enum RecurrenceFrequency(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDaily("Daily"),
  valueWeekly("Weekly");

  static RecurrenceFrequency fromValue(String value) => switch (value) {
    "Daily" => .valueDaily,
    "Weekly" => .valueWeekly,
    _ => throw ArgumentError('Unknown RecurrenceFrequency value: $value'),
  };
}
