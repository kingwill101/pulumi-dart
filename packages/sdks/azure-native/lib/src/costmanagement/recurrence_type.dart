import 'package:pulumi/pulumi.dart' as pulumi;

/// The schedule recurrence.
enum RecurrenceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDaily("Daily"),
  valueWeekly("Weekly"),
  valueMonthly("Monthly"),
  valueAnnually("Annually");

  static RecurrenceType fromValue(String value) => switch (value) {
    "Daily" => .valueDaily,
    "Weekly" => .valueWeekly,
    "Monthly" => .valueMonthly,
    "Annually" => .valueAnnually,
    _ => throw ArgumentError('Unknown RecurrenceType value: $value'),
  };
}
