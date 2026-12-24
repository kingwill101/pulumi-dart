import 'package:pulumi/pulumi.dart' as pulumi;

enum DayOfWeek(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFriday("Friday"),
  valueMonday("Monday"),
  valueSaturday("Saturday"),
  valueSunday("Sunday"),
  valueThursday("Thursday"),
  valueTuesday("Tuesday"),
  valueWednesday("Wednesday");

  static DayOfWeek fromValue(String value) => switch (value) {
    "Friday" => .valueFriday,
    "Monday" => .valueMonday,
    "Saturday" => .valueSaturday,
    "Sunday" => .valueSunday,
    "Thursday" => .valueThursday,
    "Tuesday" => .valueTuesday,
    "Wednesday" => .valueWednesday,
    _ => throw ArgumentError('Unknown DayOfWeek value: $value'),
  };
}
