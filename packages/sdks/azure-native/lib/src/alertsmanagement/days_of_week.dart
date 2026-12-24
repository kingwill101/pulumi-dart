import 'package:pulumi/pulumi.dart' as pulumi;

/// Days of week.
enum DaysOfWeek(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sunday("Sunday"),
  monday("Monday"),
  tuesday("Tuesday"),
  wednesday("Wednesday"),
  thursday("Thursday"),
  friday("Friday"),
  saturday("Saturday");

  static DaysOfWeek fromValue(String value) => switch (value) {
    "Sunday" => .sunday,
    "Monday" => .monday,
    "Tuesday" => .tuesday,
    "Wednesday" => .wednesday,
    "Thursday" => .thursday,
    "Friday" => .friday,
    "Saturday" => .saturday,
    _ => throw ArgumentError('Unknown DaysOfWeek value: $value'),
  };
}
