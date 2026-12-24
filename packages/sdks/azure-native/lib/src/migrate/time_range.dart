import 'package:pulumi/pulumi.dart' as pulumi;

/// Time Range for which the historic utilization data should be considered for
/// assessment.
enum TimeRange(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  day("Day"),
  week("Week"),
  month("Month"),
  custom("Custom");

  static TimeRange fromValue(String value) => switch (value) {
    "Day" => .day,
    "Week" => .week,
    "Month" => .month,
    "Custom" => .custom,
    _ => throw ArgumentError('Unknown TimeRange value: $value'),
  };
}
