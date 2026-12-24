import 'package:pulumi/pulumi.dart' as pulumi;

enum WeeklyScheduleDaysOfWeekItemAlloydbV1alpha(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  dayOfWeekUnspecified("DAY_OF_WEEK_UNSPECIFIED"),
  monday("MONDAY"),
  tuesday("TUESDAY"),
  wednesday("WEDNESDAY"),
  thursday("THURSDAY"),
  friday("FRIDAY"),
  saturday("SATURDAY"),
  sunday("SUNDAY");

  static WeeklyScheduleDaysOfWeekItemAlloydbV1alpha fromValue(String value) =>
      switch (value) {
        "DAY_OF_WEEK_UNSPECIFIED" => .dayOfWeekUnspecified,
        "MONDAY" => .monday,
        "TUESDAY" => .tuesday,
        "WEDNESDAY" => .wednesday,
        "THURSDAY" => .thursday,
        "FRIDAY" => .friday,
        "SATURDAY" => .saturday,
        "SUNDAY" => .sunday,
        _ => throw ArgumentError(
          'Unknown WeeklyScheduleDaysOfWeekItemAlloydbV1alpha value: $value',
        ),
      };
}
