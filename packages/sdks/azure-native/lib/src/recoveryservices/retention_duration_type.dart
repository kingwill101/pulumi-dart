import 'package:pulumi/pulumi.dart' as pulumi;

/// Retention duration type: days/weeks/months/years
/// Used only if TieringMode is set to TierAfter
enum RetentionDurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInvalid("Invalid"),
  valueDays("Days"),
  valueWeeks("Weeks"),
  valueMonths("Months"),
  valueYears("Years");

  static RetentionDurationType fromValue(String value) => switch (value) {
    "Invalid" => .valueInvalid,
    "Days" => .valueDays,
    "Weeks" => .valueWeeks,
    "Months" => .valueMonths,
    "Years" => .valueYears,
    _ => throw ArgumentError('Unknown RetentionDurationType value: $value'),
  };
}
