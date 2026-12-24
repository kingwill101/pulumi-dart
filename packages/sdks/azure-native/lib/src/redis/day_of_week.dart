import 'package:pulumi/pulumi.dart' as pulumi;

/// Day of the week when a cache can be patched.
enum DayOfWeek(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  monday("Monday"),
  tuesday("Tuesday"),
  wednesday("Wednesday"),
  thursday("Thursday"),
  friday("Friday"),
  saturday("Saturday"),
  sunday("Sunday"),
  everyday("Everyday"),
  weekend("Weekend");

  static DayOfWeek fromValue(String value) => switch (value) {
    "Monday" => .monday,
    "Tuesday" => .tuesday,
    "Wednesday" => .wednesday,
    "Thursday" => .thursday,
    "Friday" => .friday,
    "Saturday" => .saturday,
    "Sunday" => .sunday,
    "Everyday" => .everyday,
    "Weekend" => .weekend,
    _ => throw ArgumentError('Unknown DayOfWeek value: $value'),
  };
}
