import 'package:pulumi/pulumi.dart' as pulumi;

/// The part of the time to keep.
enum GooglePrivacyDlpV2TimePartConfigPartToExtract(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  timePartUnspecified("TIME_PART_UNSPECIFIED"),
  year("YEAR"),
  month("MONTH"),
  dayOfMonth("DAY_OF_MONTH"),
  dayOfWeek("DAY_OF_WEEK"),
  weekOfYear("WEEK_OF_YEAR"),
  hourOfDay("HOUR_OF_DAY");

  static GooglePrivacyDlpV2TimePartConfigPartToExtract fromValue(
    String value,
  ) => switch (value) {
    "TIME_PART_UNSPECIFIED" => .timePartUnspecified,
    "YEAR" => .year,
    "MONTH" => .month,
    "DAY_OF_MONTH" => .dayOfMonth,
    "DAY_OF_WEEK" => .dayOfWeek,
    "WEEK_OF_YEAR" => .weekOfYear,
    "HOUR_OF_DAY" => .hourOfDay,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2TimePartConfigPartToExtract value: $value',
    ),
  };
}
