import 'package:pulumi/pulumi.dart' as pulumi;

/// The day of week.
enum DayOfWeek(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMonday("Monday"),
  valueTuesday("Tuesday"),
  valueWednesday("Wednesday"),
  valueThursday("Thursday"),
  valueFriday("Friday"),
  valueSaturday("Saturday"),
  valueSunday("Sunday");

  static DayOfWeek fromValue(String value) => switch (value) {
    "Monday" => .valueMonday,
    "Tuesday" => .valueTuesday,
    "Wednesday" => .valueWednesday,
    "Thursday" => .valueThursday,
    "Friday" => .valueFriday,
    "Saturday" => .valueSaturday,
    "Sunday" => .valueSunday,
    _ => throw ArgumentError('Unknown DayOfWeek value: $value'),
  };
}
