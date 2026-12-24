import 'package:pulumi/pulumi.dart' as pulumi;

/// Action to execute when ActionCondition is true. When RETRY_TASK is specified, we will retry failed tasks if we notice any exit code match and fail tasks if no match is found. Likewise, when FAIL_TASK is specified, we will fail tasks if we notice any exit code match and retry tasks if no match is found.
enum LifecyclePolicyAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  actionUnspecified("ACTION_UNSPECIFIED"),
  retryTask("RETRY_TASK"),
  failTask("FAIL_TASK");

  static LifecyclePolicyAction fromValue(String value) => switch (value) {
    "ACTION_UNSPECIFIED" => .actionUnspecified,
    "RETRY_TASK" => .retryTask,
    "FAIL_TASK" => .failTask,
    _ => throw ArgumentError('Unknown LifecyclePolicyAction value: $value'),
  };
}
