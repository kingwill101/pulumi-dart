import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Dictates how next tasks will be executed.
enum GoogleCloudIntegrationsV1alphaTriggerConfigNextTasksExecutionPolicy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  nextTasksExecutionPolicyUnspecified(
    "NEXT_TASKS_EXECUTION_POLICY_UNSPECIFIED",
  ),
  runAllMatch("RUN_ALL_MATCH"),
  runFirstMatch("RUN_FIRST_MATCH");

  static GoogleCloudIntegrationsV1alphaTriggerConfigNextTasksExecutionPolicy
  fromValue(String value) => switch (value) {
    "NEXT_TASKS_EXECUTION_POLICY_UNSPECIFIED" =>
      .nextTasksExecutionPolicyUnspecified,
    "RUN_ALL_MATCH" => .runAllMatch,
    "RUN_FIRST_MATCH" => .runFirstMatch,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaTriggerConfigNextTasksExecutionPolicy value: $value',
    ),
  };
}
