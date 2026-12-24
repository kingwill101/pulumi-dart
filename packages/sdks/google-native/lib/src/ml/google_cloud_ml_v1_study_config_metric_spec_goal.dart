import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The optimization goal of the metric.
enum GoogleCloudMlV1StudyConfigMetricSpecGoal(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  goalTypeUnspecified("GOAL_TYPE_UNSPECIFIED"),
  maximize("MAXIMIZE"),
  minimize("MINIMIZE");

  static GoogleCloudMlV1StudyConfigMetricSpecGoal fromValue(String value) =>
      switch (value) {
        "GOAL_TYPE_UNSPECIFIED" => .goalTypeUnspecified,
        "MAXIMIZE" => .maximize,
        "MINIMIZE" => .minimize,
        _ => throw ArgumentError(
          'Unknown GoogleCloudMlV1StudyConfigMetricSpecGoal value: $value',
        ),
      };
}
