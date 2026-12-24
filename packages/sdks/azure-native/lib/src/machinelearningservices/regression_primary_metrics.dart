import 'package:pulumi/pulumi.dart' as pulumi;

/// Primary metrics for Regression task.
enum RegressionPrimaryMetrics(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  spearmanCorrelation("SpearmanCorrelation"),
  normalizedRootMeanSquaredError("NormalizedRootMeanSquaredError"),
  r2Score("R2Score"),
  normalizedMeanAbsoluteError("NormalizedMeanAbsoluteError");

  static RegressionPrimaryMetrics fromValue(String value) => switch (value) {
    "SpearmanCorrelation" => .spearmanCorrelation,
    "NormalizedRootMeanSquaredError" => .normalizedRootMeanSquaredError,
    "R2Score" => .r2Score,
    "NormalizedMeanAbsoluteError" => .normalizedMeanAbsoluteError,
    _ => throw ArgumentError('Unknown RegressionPrimaryMetrics value: $value'),
  };
}
