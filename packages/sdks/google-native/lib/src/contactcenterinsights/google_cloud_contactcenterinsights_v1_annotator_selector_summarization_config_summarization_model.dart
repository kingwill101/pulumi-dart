import 'package:pulumi/pulumi.dart' as pulumi;

/// Default summarization model to be used.
enum GoogleCloudContactcenterinsightsV1AnnotatorSelectorSummarizationConfigSummarizationModel(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  summarizationModelUnspecified("SUMMARIZATION_MODEL_UNSPECIFIED"),
  baselineModel("BASELINE_MODEL");

  static GoogleCloudContactcenterinsightsV1AnnotatorSelectorSummarizationConfigSummarizationModel
  fromValue(String value) => switch (value) {
    "SUMMARIZATION_MODEL_UNSPECIFIED" => .summarizationModelUnspecified,
    "BASELINE_MODEL" => .baselineModel,
    _ => throw ArgumentError(
      'Unknown GoogleCloudContactcenterinsightsV1AnnotatorSelectorSummarizationConfigSummarizationModel value: $value',
    ),
  };
}
