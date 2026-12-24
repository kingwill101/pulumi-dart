import 'package:pulumi/pulumi.dart' as pulumi;

/// The day of the week.
enum WeekDay(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSunday("Sunday"),
  valueMonday("Monday"),
  valueTuesday("Tuesday"),
  valueWednesday("Wednesday"),
  valueThursday("Thursday"),
  valueFriday("Friday"),
  valueSaturday("Saturday");

  static WeekDay fromValue(String value) => switch (value) {
    "Sunday" => .valueSunday,
    "Monday" => .valueMonday,
    "Tuesday" => .valueTuesday,
    "Wednesday" => .valueWednesday,
    "Thursday" => .valueThursday,
    "Friday" => .valueFriday,
    "Saturday" => .valueSaturday,
    _ => throw ArgumentError('Unknown WeekDay value: $value'),
  };
}
