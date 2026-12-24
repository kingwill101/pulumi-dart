import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies when the recurrence should be applied.
enum RecurrenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  daily("Daily"),
  weekly("Weekly"),
  monthly("Monthly");

  static RecurrenceType fromValue(String value) => switch (value) {
    "Daily" => .daily,
    "Weekly" => .weekly,
    "Monthly" => .monthly,
    _ => throw ArgumentError('Unknown RecurrenceType value: $value'),
  };
}
