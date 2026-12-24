import 'package:pulumi/pulumi.dart' as pulumi;

/// The search algorithm specified for the study.
enum GoogleCloudMlV1StudyConfigAlgorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  algorithmUnspecified("ALGORITHM_UNSPECIFIED"),
  gaussianProcessBandit("GAUSSIAN_PROCESS_BANDIT"),
  gridSearch("GRID_SEARCH"),
  randomSearch("RANDOM_SEARCH");

  static GoogleCloudMlV1StudyConfigAlgorithm fromValue(String value) =>
      switch (value) {
        "ALGORITHM_UNSPECIFIED" => .algorithmUnspecified,
        "GAUSSIAN_PROCESS_BANDIT" => .gaussianProcessBandit,
        "GRID_SEARCH" => .gridSearch,
        "RANDOM_SEARCH" => .randomSearch,
        _ => throw ArgumentError(
          'Unknown GoogleCloudMlV1StudyConfigAlgorithm value: $value',
        ),
      };
}
