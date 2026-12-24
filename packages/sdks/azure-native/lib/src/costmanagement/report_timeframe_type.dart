import 'package:pulumi/pulumi.dart' as pulumi;

/// The time frame for pulling data for the report. If custom, then a specific time period must be provided.
enum ReportTimeframeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueWeekToDate("WeekToDate"),
  valueMonthToDate("MonthToDate"),
  valueYearToDate("YearToDate"),
  valueCustom("Custom");

  static ReportTimeframeType fromValue(String value) => switch (value) {
    "WeekToDate" => .valueWeekToDate,
    "MonthToDate" => .valueMonthToDate,
    "YearToDate" => .valueYearToDate,
    "Custom" => .valueCustom,
    _ => throw ArgumentError('Unknown ReportTimeframeType value: $value'),
  };
}
