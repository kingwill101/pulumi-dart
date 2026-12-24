import 'package:pulumi/pulumi.dart' as pulumi;

/// Time frame of the report.
enum UtilizationReportTimeFrameVmmigrationV1alpha1(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  timeFrameUnspecified("TIME_FRAME_UNSPECIFIED"),
  week("WEEK"),
  month("MONTH"),
  year("YEAR");

  static UtilizationReportTimeFrameVmmigrationV1alpha1 fromValue(
    String value,
  ) => switch (value) {
    "TIME_FRAME_UNSPECIFIED" => .timeFrameUnspecified,
    "WEEK" => .week,
    "MONTH" => .month,
    "YEAR" => .year,
    _ => throw ArgumentError(
      'Unknown UtilizationReportTimeFrameVmmigrationV1alpha1 value: $value',
    ),
  };
}
