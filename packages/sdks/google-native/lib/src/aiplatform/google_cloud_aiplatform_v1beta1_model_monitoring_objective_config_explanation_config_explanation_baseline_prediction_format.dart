import 'package:pulumi/pulumi.dart' as pulumi;

/// The storage format of the predictions generated BatchPrediction job.
enum GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaselinePredictionFormat(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  predictionFormatUnspecified("PREDICTION_FORMAT_UNSPECIFIED"),
  jsonl("JSONL"),
  bigquery("BIGQUERY");

  static GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaselinePredictionFormat
  fromValue(String value) => switch (value) {
    "PREDICTION_FORMAT_UNSPECIFIED" => .predictionFormatUnspecified,
    "JSONL" => .jsonl,
    "BIGQUERY" => .bigquery,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1ModelMonitoringObjectiveConfigExplanationConfigExplanationBaselinePredictionFormat value: $value',
    ),
  };
}
