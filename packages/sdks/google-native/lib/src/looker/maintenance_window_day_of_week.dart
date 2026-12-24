import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Day of the week for this MaintenanceWindow (in UTC).
enum MaintenanceWindowDayOfWeek(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dayOfWeekUnspecified("DAY_OF_WEEK_UNSPECIFIED"),
  monday("MONDAY"),
  tuesday("TUESDAY"),
  wednesday("WEDNESDAY"),
  thursday("THURSDAY"),
  friday("FRIDAY"),
  saturday("SATURDAY"),
  sunday("SUNDAY");

  static MaintenanceWindowDayOfWeek fromValue(String value) => switch (value) {
    "DAY_OF_WEEK_UNSPECIFIED" => .dayOfWeekUnspecified,
    "MONDAY" => .monday,
    "TUESDAY" => .tuesday,
    "WEDNESDAY" => .wednesday,
    "THURSDAY" => .thursday,
    "FRIDAY" => .friday,
    "SATURDAY" => .saturday,
    "SUNDAY" => .sunday,
    _ => throw ArgumentError(
      'Unknown MaintenanceWindowDayOfWeek value: $value',
    ),
  };
}
