import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The aggregate metric to evaluate.
enum GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectationStatistic(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  statisticUndefined("STATISTIC_UNDEFINED"),
  mean("MEAN"),
  min("MIN"),
  max("MAX");

  static GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectationStatistic
  fromValue(String value) => switch (value) {
    "STATISTIC_UNDEFINED" => .statisticUndefined,
    "MEAN" => .mean,
    "MIN" => .min,
    "MAX" => .max,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDataplexV1DataQualityRuleStatisticRangeExpectationStatistic value: $value',
    ),
  };
}
