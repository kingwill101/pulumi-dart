import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The optimization goal of the metric.
enum GoogleCloudAiplatformV1StudySpecMetricSpecGoal(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  goalTypeUnspecified("GOAL_TYPE_UNSPECIFIED"),
  maximize("MAXIMIZE"),
  minimize("MINIMIZE");

  static GoogleCloudAiplatformV1StudySpecMetricSpecGoal fromValue(
    String value,
  ) => switch (value) {
    "GOAL_TYPE_UNSPECIFIED" => .goalTypeUnspecified,
    "MAXIMIZE" => .maximize,
    "MINIMIZE" => .minimize,
    _ => throw ArgumentError(
      'Unknown GoogleCloudAiplatformV1StudySpecMetricSpecGoal value: $value',
    ),
  };
}
