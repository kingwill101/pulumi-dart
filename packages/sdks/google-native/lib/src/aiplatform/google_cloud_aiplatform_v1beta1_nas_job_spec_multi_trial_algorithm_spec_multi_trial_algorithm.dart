import 'package:pulumi/pulumi.dart' as pulumi;

/// The multi-trial Neural Architecture Search (NAS) algorithm type. Defaults to `REINFORCEMENT_LEARNING`.
enum GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecMultiTrialAlgorithm(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  multiTrialAlgorithmUnspecified("MULTI_TRIAL_ALGORITHM_UNSPECIFIED"),
  reinforcementLearning("REINFORCEMENT_LEARNING"),
  gridSearch("GRID_SEARCH");

  static GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecMultiTrialAlgorithm
  fromValue(String value) => switch (value) {
    "MULTI_TRIAL_ALGORITHM_UNSPECIFIED" => .multiTrialAlgorithmUnspecified,
    "REINFORCEMENT_LEARNING" => .reinforcementLearning,
    "GRID_SEARCH" => .gridSearch,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecMultiTrialAlgorithm value: $value',
    ),
  };
}
