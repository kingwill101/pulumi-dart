import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The search algorithm specified for the hyperparameter tuning job. Uses the default AI Platform hyperparameter tuning algorithm if unspecified.
enum GoogleCloudMlV1HyperparameterSpecAlgorithm(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  algorithmUnspecified("ALGORITHM_UNSPECIFIED"),
  gridSearch("GRID_SEARCH"),
  randomSearch("RANDOM_SEARCH");

  static GoogleCloudMlV1HyperparameterSpecAlgorithm fromValue(String value) =>
      switch (value) {
        "ALGORITHM_UNSPECIFIED" => .algorithmUnspecified,
        "GRID_SEARCH" => .gridSearch,
        "RANDOM_SEARCH" => .randomSearch,
        _ => throw ArgumentError(
          'Unknown GoogleCloudMlV1HyperparameterSpecAlgorithm value: $value',
        ),
      };
}
