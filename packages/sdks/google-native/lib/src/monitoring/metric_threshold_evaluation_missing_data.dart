import 'package:pulumi/pulumi.dart' as pulumi;

/// A condition control that determines how metric-threshold conditions are evaluated when data stops arriving.
enum MetricThresholdEvaluationMissingData(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  evaluationMissingDataUnspecified("EVALUATION_MISSING_DATA_UNSPECIFIED"),
  evaluationMissingDataInactive("EVALUATION_MISSING_DATA_INACTIVE"),
  evaluationMissingDataActive("EVALUATION_MISSING_DATA_ACTIVE"),
  evaluationMissingDataNoOp("EVALUATION_MISSING_DATA_NO_OP");

  static MetricThresholdEvaluationMissingData fromValue(String value) =>
      switch (value) {
        "EVALUATION_MISSING_DATA_UNSPECIFIED" =>
          .evaluationMissingDataUnspecified,
        "EVALUATION_MISSING_DATA_INACTIVE" => .evaluationMissingDataInactive,
        "EVALUATION_MISSING_DATA_ACTIVE" => .evaluationMissingDataActive,
        "EVALUATION_MISSING_DATA_NO_OP" => .evaluationMissingDataNoOp,
        _ => throw ArgumentError(
          'Unknown MetricThresholdEvaluationMissingData value: $value',
        ),
      };
}
