import 'package:pulumi/pulumi.dart' as pulumi;

/// The observation noise level of the study. Currently only supported by the Vertex AI Vizier service. Not supported by HyperparameterTuningJob or TrainingPipeline.
enum GoogleCloudAiplatformV1beta1StudySpecObservationNoise(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  observationNoiseUnspecified("OBSERVATION_NOISE_UNSPECIFIED"),
  low("LOW"),
  high("HIGH");

  static GoogleCloudAiplatformV1beta1StudySpecObservationNoise fromValue(
    String value,
  ) => switch (value) {
    "OBSERVATION_NOISE_UNSPECIFIED" => .observationNoiseUnspecified,
    "LOW" => .low,
    "HIGH" => .high,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1StudySpecObservationNoise value: $value',
    ),
  };
}
