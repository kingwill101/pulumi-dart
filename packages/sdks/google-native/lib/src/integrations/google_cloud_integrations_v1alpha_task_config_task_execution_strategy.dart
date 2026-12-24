import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. The policy dictating the execution strategy of this task.
enum GoogleCloudIntegrationsV1alphaTaskConfigTaskExecutionStrategy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  taskExecutionStrategyUnspecified("TASK_EXECUTION_STRATEGY_UNSPECIFIED"),
  whenAllSucceed("WHEN_ALL_SUCCEED"),
  whenAnySucceed("WHEN_ANY_SUCCEED"),
  whenAllTasksAndConditionsSucceed("WHEN_ALL_TASKS_AND_CONDITIONS_SUCCEED");

  static GoogleCloudIntegrationsV1alphaTaskConfigTaskExecutionStrategy
  fromValue(String value) => switch (value) {
    "TASK_EXECUTION_STRATEGY_UNSPECIFIED" => .taskExecutionStrategyUnspecified,
    "WHEN_ALL_SUCCEED" => .whenAllSucceed,
    "WHEN_ANY_SUCCEED" => .whenAnySucceed,
    "WHEN_ALL_TASKS_AND_CONDITIONS_SUCCEED" =>
      .whenAllTasksAndConditionsSucceed,
    _ => throw ArgumentError(
      'Unknown GoogleCloudIntegrationsV1alphaTaskConfigTaskExecutionStrategy value: $value',
    ),
  };
}
