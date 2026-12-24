import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a schedule that runs on specific days of the week. Specify one or more days. The following options are available: MONDAY, TUESDAY, WEDNESDAY, THURSDAY, FRIDAY, SATURDAY, SUNDAY.
enum ResourcePolicyWeeklyCycleDayOfWeekDay(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  friday("FRIDAY"),
  invalid("INVALID"),
  monday("MONDAY"),
  saturday("SATURDAY"),
  sunday("SUNDAY"),
  thursday("THURSDAY"),
  tuesday("TUESDAY"),
  wednesday("WEDNESDAY");

  static ResourcePolicyWeeklyCycleDayOfWeekDay fromValue(String value) =>
      switch (value) {
        "FRIDAY" => .friday,
        "INVALID" => .invalid,
        "MONDAY" => .monday,
        "SATURDAY" => .saturday,
        "SUNDAY" => .sunday,
        "THURSDAY" => .thursday,
        "TUESDAY" => .tuesday,
        "WEDNESDAY" => .wednesday,
        _ => throw ArgumentError(
          'Unknown ResourcePolicyWeeklyCycleDayOfWeekDay value: $value',
        ),
      };
}
