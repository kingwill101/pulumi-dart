import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The policy dictating the execution of the next set of tasks for the current task.
enum GoogleCloudIntegrationsV1alphaTaskConfigNextTasksExecutionPolicy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  nextTasksExecutionPolicyUnspecified(
    "NEXT_TASKS_EXECUTION_POLICY_UNSPECIFIED",
  ),
  runAllMatch("RUN_ALL_MATCH"),
  runFirstMatch("RUN_FIRST_MATCH");

  static GoogleCloudIntegrationsV1alphaTaskConfigNextTasksExecutionPolicy
  fromValue(String value) => switch (value) {
    "NEXT_TASKS_EXECUTION_POLICY_UNSPECIFIED" =>
      .nextTasksExecutionPolicyUnspecified,
    "RUN_ALL_MATCH" => .runAllMatch,
    "RUN_FIRST_MATCH" => .runFirstMatch,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaTaskConfigNextTasksExecutionPolicy value: $value',
    ),
  };
}
