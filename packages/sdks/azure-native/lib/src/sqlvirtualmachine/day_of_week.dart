import 'package:pulumi/pulumi.dart' as pulumi;

/// Day of week to apply the patch on.
enum DayOfWeek(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEveryday("Everyday"),
  valueMonday("Monday"),
  valueTuesday("Tuesday"),
  valueWednesday("Wednesday"),
  valueThursday("Thursday"),
  valueFriday("Friday"),
  valueSaturday("Saturday"),
  valueSunday("Sunday");

  static DayOfWeek fromValue(String value) => switch (value) {
    "Everyday" => .valueEveryday,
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
