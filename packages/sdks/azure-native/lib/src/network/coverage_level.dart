import 'package:pulumi/pulumi.dart' as pulumi;

/// Test coverage for the endpoint.
enum CoverageLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueLow("Low"),
  valueBelowAverage("BelowAverage"),
  valueAverage("Average"),
  valueAboveAverage("AboveAverage"),
  valueFull("Full");

  static CoverageLevel fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "Low" => .valueLow,
    "BelowAverage" => .valueBelowAverage,
    "Average" => .valueAverage,
    "AboveAverage" => .valueAboveAverage,
    "Full" => .valueFull,
    _ => throw ArgumentError('Unknown CoverageLevel value: $value'),
  };
}
