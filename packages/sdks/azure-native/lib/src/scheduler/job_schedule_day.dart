import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets the day. Must be one of monday, tuesday, wednesday, thursday, friday, saturday, sunday.
enum JobScheduleDay(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMonday("Monday"),
  valueTuesday("Tuesday"),
  valueWednesday("Wednesday"),
  valueThursday("Thursday"),
  valueFriday("Friday"),
  valueSaturday("Saturday"),
  valueSunday("Sunday");

  static JobScheduleDay fromValue(String value) => switch (value) {
    "Monday" => .valueMonday,
    "Tuesday" => .valueTuesday,
    "Wednesday" => .valueWednesday,
    "Thursday" => .valueThursday,
    "Friday" => .valueFriday,
    "Saturday" => .valueSaturday,
    "Sunday" => .valueSunday,
    _ => throw ArgumentError('Unknown JobScheduleDay value: $value'),
  };
}
