import 'package:pulumi/pulumi.dart' as pulumi;

/// Count-based metric type. Only one of type or count_type is specified in each Metric.
enum GoogleCloudDialogflowCxV3beta1ExperimentResultMetricCountType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  countTypeUnspecified("COUNT_TYPE_UNSPECIFIED"),
  totalNoMatchCount("TOTAL_NO_MATCH_COUNT"),
  totalTurnCount("TOTAL_TURN_COUNT"),
  averageTurnCount("AVERAGE_TURN_COUNT");

  static GoogleCloudDialogflowCxV3beta1ExperimentResultMetricCountType
  fromValue(String value) => switch (value) {
    "COUNT_TYPE_UNSPECIFIED" => .countTypeUnspecified,
    "TOTAL_NO_MATCH_COUNT" => .totalNoMatchCount,
    "TOTAL_TURN_COUNT" => .totalTurnCount,
    "AVERAGE_TURN_COUNT" => .averageTurnCount,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3beta1ExperimentResultMetricCountType value: $value',
    ),
  };
}
