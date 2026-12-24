import 'package:pulumi/pulumi.dart' as pulumi;

/// Enum of weekday
enum ComputeWeekDay(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  monday("Monday"),
  tuesday("Tuesday"),
  wednesday("Wednesday"),
  thursday("Thursday"),
  friday("Friday"),
  saturday("Saturday"),
  sunday("Sunday");

  static ComputeWeekDay fromValue(String value) => switch (value) {
    "Monday" => .monday,
    "Tuesday" => .tuesday,
    "Wednesday" => .wednesday,
    "Thursday" => .thursday,
    "Friday" => .friday,
    "Saturday" => .saturday,
    "Sunday" => .sunday,
    _ => throw ArgumentError('Unknown ComputeWeekDay value: $value'),
  };
}
