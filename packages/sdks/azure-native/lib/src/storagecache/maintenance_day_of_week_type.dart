import 'package:pulumi/pulumi.dart' as pulumi;

/// Day of the week on which the maintenance window will occur.
enum MaintenanceDayOfWeekType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMonday("Monday"),
  valueTuesday("Tuesday"),
  valueWednesday("Wednesday"),
  valueThursday("Thursday"),
  valueFriday("Friday"),
  valueSaturday("Saturday"),
  valueSunday("Sunday");

  static MaintenanceDayOfWeekType fromValue(String value) => switch (value) {
    "Monday" => .valueMonday,
    "Tuesday" => .valueTuesday,
    "Wednesday" => .valueWednesday,
    "Thursday" => .valueThursday,
    "Friday" => .valueFriday,
    "Saturday" => .valueSaturday,
    "Sunday" => .valueSunday,
    _ => throw ArgumentError('Unknown MaintenanceDayOfWeekType value: $value'),
  };
}
