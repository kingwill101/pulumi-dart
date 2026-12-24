import 'package:pulumi/pulumi.dart' as pulumi;

/// Primary metrics for classification multilabel tasks.
enum ClassificationMultilabelPrimaryMetrics(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aUCWeighted("AUCWeighted"),
  accuracy("Accuracy"),
  normMacroRecall("NormMacroRecall"),
  averagePrecisionScoreWeighted("AveragePrecisionScoreWeighted"),
  precisionScoreWeighted("PrecisionScoreWeighted"),
  iOU("IOU");

  static ClassificationMultilabelPrimaryMetrics fromValue(String value) =>
      switch (value) {
        "AUCWeighted" => .aUCWeighted,
        "Accuracy" => .accuracy,
        "NormMacroRecall" => .normMacroRecall,
        "AveragePrecisionScoreWeighted" => .averagePrecisionScoreWeighted,
        "PrecisionScoreWeighted" => .precisionScoreWeighted,
        "IOU" => .iOU,
        _ => throw ArgumentError(
          'Unknown ClassificationMultilabelPrimaryMetrics value: $value',
        ),
      };
}
