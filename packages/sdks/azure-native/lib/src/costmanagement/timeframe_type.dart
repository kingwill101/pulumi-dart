import 'package:pulumi/pulumi.dart' as pulumi;

/// The time frame for pulling data for the report. If custom, then a specific time period must be provided.
enum TimeframeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWeekToDate("WeekToDate"),
  valueMonthToDate("MonthToDate"),
  valueCustom("Custom");

  static TimeframeType fromValue(String value) => switch (value) {
    "WeekToDate" => .valueWeekToDate,
    "MonthToDate" => .valueMonthToDate,
    "Custom" => .valueCustom,
    _ => throw ArgumentError('Unknown TimeframeType value: $value'),
  };
}
