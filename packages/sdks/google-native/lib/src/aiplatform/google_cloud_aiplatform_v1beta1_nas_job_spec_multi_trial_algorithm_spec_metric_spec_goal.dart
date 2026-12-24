import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The optimization goal of the metric.
enum GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecMetricSpecGoal(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  goalTypeUnspecified("GOAL_TYPE_UNSPECIFIED"),
  maximize("MAXIMIZE"),
  minimize("MINIMIZE");

  static GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecMetricSpecGoal
  fromValue(String value) => switch (value) {
    "GOAL_TYPE_UNSPECIFIED" => .goalTypeUnspecified,
    "MAXIMIZE" => .maximize,
    "MINIMIZE" => .minimize,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1beta1NasJobSpecMultiTrialAlgorithmSpecMetricSpecGoal value: $value',
    ),
  };
}
