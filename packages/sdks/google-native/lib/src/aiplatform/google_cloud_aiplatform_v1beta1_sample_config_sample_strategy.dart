import 'package:pulumi/pulumi.dart' as pulumi;

/// Field to choose sampling strategy. Sampling strategy will decide which data should be selected for human labeling in every batch.
enum GoogleCloudAiplatformV1beta1SampleConfigSampleStrategy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  sampleStrategyUnspecified("SAMPLE_STRATEGY_UNSPECIFIED"),
  uncertainty("UNCERTAINTY");

  static GoogleCloudAiplatformV1beta1SampleConfigSampleStrategy fromValue(
    String value,
  ) => switch (value) {
    "SAMPLE_STRATEGY_UNSPECIFIED" => .sampleStrategyUnspecified,
    "UNCERTAINTY" => .uncertainty,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1SampleConfigSampleStrategy value: $value',
    ),
  };
}
