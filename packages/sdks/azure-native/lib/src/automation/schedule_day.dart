import 'package:pulumi/pulumi.dart' as pulumi;

/// Day of the occurrence. Must be one of monday, tuesday, wednesday, thursday, friday, saturday, sunday.
enum ScheduleDay(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  monday("Monday"),
  tuesday("Tuesday"),
  wednesday("Wednesday"),
  thursday("Thursday"),
  friday("Friday"),
  saturday("Saturday"),
  sunday("Sunday");

  static ScheduleDay fromValue(String value) => switch (value) {
    "Monday" => .monday,
    "Tuesday" => .tuesday,
    "Wednesday" => .wednesday,
    "Thursday" => .thursday,
    "Friday" => .friday,
    "Saturday" => .saturday,
    "Sunday" => .sunday,
    _ => throw ArgumentError('Unknown ScheduleDay value: $value'),
  };
}
