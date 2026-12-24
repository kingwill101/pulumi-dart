import 'package:pulumi/pulumi.dart' as pulumi;

/// Days of Week.
enum DaysOfWeek(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMonday("Monday"),
  valueTuesday("Tuesday"),
  valueWednesday("Wednesday"),
  valueThursday("Thursday"),
  valueFriday("Friday"),
  valueSaturday("Saturday"),
  valueSunday("Sunday");

  static DaysOfWeek fromValue(String value) => switch (value) {
    "Monday" => .valueMonday,
    "Tuesday" => .valueTuesday,
    "Wednesday" => .valueWednesday,
    "Thursday" => .valueThursday,
    "Friday" => .valueFriday,
    "Saturday" => .valueSaturday,
    "Sunday" => .valueSunday,
    _ => throw ArgumentError('Unknown DaysOfWeek value: $value'),
  };
}
