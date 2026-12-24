import 'package:pulumi/pulumi.dart' as pulumi;

/// The granularity of rows in the report.
enum ReportGranularityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDaily("Daily"),
  valueMonthly("Monthly");

  static ReportGranularityType fromValue(String value) => switch (value) {
    "Daily" => .valueDaily,
    "Monthly" => .valueMonthly,
    _ => throw ArgumentError('Unknown ReportGranularityType value: $value'),
  };
}
