import 'package:pulumi/pulumi.dart' as pulumi;

/// The comparison to apply between the time series (indicated by filter and aggregation) and the threshold (indicated by threshold_value). The comparison is applied on each time series, with the time series on the left-hand side and the threshold on the right-hand side.Only COMPARISON_LT and COMPARISON_GT are supported currently.
enum MetricThresholdComparison(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  comparisonUnspecified("COMPARISON_UNSPECIFIED"),
  comparisonGt("COMPARISON_GT"),
  comparisonGe("COMPARISON_GE"),
  comparisonLt("COMPARISON_LT"),
  comparisonLe("COMPARISON_LE"),
  comparisonEq("COMPARISON_EQ"),
  comparisonNe("COMPARISON_NE");

  static MetricThresholdComparison fromValue(String value) => switch (value) {
    "COMPARISON_UNSPECIFIED" => .comparisonUnspecified,
    "COMPARISON_GT" => .comparisonGt,
    "COMPARISON_GE" => .comparisonGe,
    "COMPARISON_LT" => .comparisonLt,
    "COMPARISON_LE" => .comparisonLe,
    "COMPARISON_EQ" => .comparisonEq,
    "COMPARISON_NE" => .comparisonNe,
    _ => throw ArgumentError('Unknown MetricThresholdComparison value: $value'),
  };
}
