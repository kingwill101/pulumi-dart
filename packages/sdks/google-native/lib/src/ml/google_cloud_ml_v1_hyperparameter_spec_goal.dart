import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of goal to use for tuning. Available types are `MAXIMIZE` and `MINIMIZE`. Defaults to `MAXIMIZE`.
enum GoogleCloudMlV1HyperparameterSpecGoal(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  goalTypeUnspecified("GOAL_TYPE_UNSPECIFIED"),
  maximize("MAXIMIZE"),
  minimize("MINIMIZE");

  static GoogleCloudMlV1HyperparameterSpecGoal fromValue(String value) =>
      switch (value) {
        "GOAL_TYPE_UNSPECIFIED" => .goalTypeUnspecified,
        "MAXIMIZE" => .maximize,
        "MINIMIZE" => .minimize,
        _ => throw ArgumentError(
          'Unknown GoogleCloudMlV1HyperparameterSpecGoal value: $value',
        ),
      };
}
