import 'package:pulumi/pulumi.dart' as pulumi;

/// Primary metrics for classification tasks.
enum ClassificationPrimaryMetrics(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aUCWeighted("AUCWeighted"),
  accuracy("Accuracy"),
  normMacroRecall("NormMacroRecall"),
  averagePrecisionScoreWeighted("AveragePrecisionScoreWeighted"),
  precisionScoreWeighted("PrecisionScoreWeighted");

  static ClassificationPrimaryMetrics fromValue(String value) =>
      switch (value) {
        "AUCWeighted" => .aUCWeighted,
        "Accuracy" => .accuracy,
        "NormMacroRecall" => .normMacroRecall,
        "AveragePrecisionScoreWeighted" => .averagePrecisionScoreWeighted,
        "PrecisionScoreWeighted" => .precisionScoreWeighted,
        _ => throw ArgumentError(
          'Unknown ClassificationPrimaryMetrics value: $value',
        ),
      };
}
