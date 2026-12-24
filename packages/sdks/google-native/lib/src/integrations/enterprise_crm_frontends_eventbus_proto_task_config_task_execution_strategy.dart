import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy dictating the execution strategy of this task.
enum EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskExecutionStrategy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  whenAllSucceed("WHEN_ALL_SUCCEED"),
  whenAnySucceed("WHEN_ANY_SUCCEED"),
  whenAllTasksAndConditionsSucceed("WHEN_ALL_TASKS_AND_CONDITIONS_SUCCEED");

  static EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskExecutionStrategy
  fromValue(String value) => switch (value) {
    "WHEN_ALL_SUCCEED" => .whenAllSucceed,
    "WHEN_ANY_SUCCEED" => .whenAnySucceed,
    "WHEN_ALL_TASKS_AND_CONDITIONS_SUCCEED" =>
      .whenAllTasksAndConditionsSucceed,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskExecutionStrategy value: $value',
    ),
  };
}
