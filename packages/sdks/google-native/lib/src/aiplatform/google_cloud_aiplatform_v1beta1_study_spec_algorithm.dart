import 'package:pulumi/pulumi.dart' as pulumi;

/// The search algorithm specified for the Study.
enum GoogleCloudAiplatformV1beta1StudySpecAlgorithm(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  algorithmUnspecified("ALGORITHM_UNSPECIFIED"),
  gridSearch("GRID_SEARCH"),
  randomSearch("RANDOM_SEARCH");

  static GoogleCloudAiplatformV1beta1StudySpecAlgorithm fromValue(
    String value,
  ) => switch (value) {
    "ALGORITHM_UNSPECIFIED" => .algorithmUnspecified,
    "GRID_SEARCH" => .gridSearch,
    "RANDOM_SEARCH" => .randomSearch,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1StudySpecAlgorithm value: $value',
    ),
  };
}
