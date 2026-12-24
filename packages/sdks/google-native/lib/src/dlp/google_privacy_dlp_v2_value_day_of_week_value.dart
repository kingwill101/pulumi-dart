import 'package:pulumi/pulumi.dart' as pulumi;

/// day of week
enum GooglePrivacyDlpV2ValueDayOfWeekValue(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dayOfWeekUnspecified("DAY_OF_WEEK_UNSPECIFIED"),
  monday("MONDAY"),
  tuesday("TUESDAY"),
  wednesday("WEDNESDAY"),
  thursday("THURSDAY"),
  friday("FRIDAY"),
  saturday("SATURDAY"),
  sunday("SUNDAY");

  static GooglePrivacyDlpV2ValueDayOfWeekValue fromValue(String value) =>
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
          'Unknown GooglePrivacyDlpV2ValueDayOfWeekValue value: $value',
        ),
      };
}
