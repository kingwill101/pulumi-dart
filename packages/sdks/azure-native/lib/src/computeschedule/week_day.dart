import 'package:pulumi/pulumi.dart' as pulumi;

/// Representation of the possible selection of days in a week in a gregorian calendar
enum WeekDay(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  monday("Monday"),
  tuesday("Tuesday"),
  wednesday("Wednesday"),
  thursday("Thursday"),
  friday("Friday"),
  saturday("Saturday"),
  sunday("Sunday"),
  all("All");

  static WeekDay fromValue(String value) => switch (value) {
    "Monday" => .monday,
    "Tuesday" => .tuesday,
    "Wednesday" => .wednesday,
    "Thursday" => .thursday,
    "Friday" => .friday,
    "Saturday" => .saturday,
    "Sunday" => .sunday,
    "All" => .all,
    _ => throw ArgumentError('Unknown WeekDay value: $value'),
  };
}
