import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Type of statistical aggregation of a resource utilization data, on which to base the sizing metrics.
enum VirtualMachinePreferencesSizingOptimizationCustomParametersAggregationMethod(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  aggregationMethodUnspecified("AGGREGATION_METHOD_UNSPECIFIED"),
  aggregationMethodAverage("AGGREGATION_METHOD_AVERAGE"),
  aggregationMethodMedian("AGGREGATION_METHOD_MEDIAN"),
  aggregationMethodNinetyFifthPercentile(
    "AGGREGATION_METHOD_NINETY_FIFTH_PERCENTILE",
  ),
  aggregationMethodPeak("AGGREGATION_METHOD_PEAK");

  static VirtualMachinePreferencesSizingOptimizationCustomParametersAggregationMethod
  fromValue(String value) => switch (value) {
    "AGGREGATION_METHOD_UNSPECIFIED" => .aggregationMethodUnspecified,
    "AGGREGATION_METHOD_AVERAGE" => .aggregationMethodAverage,
    "AGGREGATION_METHOD_MEDIAN" => .aggregationMethodMedian,
    "AGGREGATION_METHOD_NINETY_FIFTH_PERCENTILE" =>
      .aggregationMethodNinetyFifthPercentile,
    "AGGREGATION_METHOD_PEAK" => .aggregationMethodPeak,
    _ => throw ArgumentError(
      'Unknown VirtualMachinePreferencesSizingOptimizationCustomParametersAggregationMethod value: $value',
    ),
  };
}
