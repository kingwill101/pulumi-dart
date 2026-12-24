import 'package:pulumi/pulumi.dart' as pulumi;

/// Time frame of the report.
enum UtilizationReportTimeFrame(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  timeFrameUnspecified("TIME_FRAME_UNSPECIFIED"),
  week("WEEK"),
  month("MONTH"),
  year("YEAR");

  static UtilizationReportTimeFrame fromValue(String value) => switch (value) {
    "TIME_FRAME_UNSPECIFIED" => .timeFrameUnspecified,
    "WEEK" => .week,
    "MONTH" => .month,
    "YEAR" => .year,
    _ => throw ArgumentError(
      'Unknown UtilizationReportTimeFrame value: $value',
    ),
  };
}
