import 'package:pulumi/pulumi.dart' as pulumi;

/// The day of week to run. DAY_OF_WEEK_UNSPECIFIED is not allowed.
enum GoogleFirestoreAdminV1WeeklyRecurrenceDay(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dayOfWeekUnspecified("DAY_OF_WEEK_UNSPECIFIED"),
  monday("MONDAY"),
  tuesday("TUESDAY"),
  wednesday("WEDNESDAY"),
  thursday("THURSDAY"),
  friday("FRIDAY"),
  saturday("SATURDAY"),
  sunday("SUNDAY");

  static GoogleFirestoreAdminV1WeeklyRecurrenceDay fromValue(String value) =>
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
          'Unknown GoogleFirestoreAdminV1WeeklyRecurrenceDay value: $value',
        ),
      };
}
