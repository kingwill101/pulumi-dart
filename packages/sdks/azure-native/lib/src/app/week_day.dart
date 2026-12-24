import 'package:pulumi/pulumi.dart' as pulumi;

/// Day of the week when a managed environment can be patched.
enum WeekDay(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMonday("Monday"),
  valueTuesday("Tuesday"),
  valueWednesday("Wednesday"),
  valueThursday("Thursday"),
  valueFriday("Friday"),
  valueSaturday("Saturday"),
  valueSunday("Sunday");

  static WeekDay fromValue(String value) => switch (value) {
    "Monday" => .valueMonday,
    "Tuesday" => .valueTuesday,
    "Wednesday" => .valueWednesday,
    "Thursday" => .valueThursday,
    "Friday" => .valueFriday,
    "Saturday" => .valueSaturday,
    "Sunday" => .valueSunday,
    _ => throw ArgumentError('Unknown WeekDay value: $value'),
  };
}
