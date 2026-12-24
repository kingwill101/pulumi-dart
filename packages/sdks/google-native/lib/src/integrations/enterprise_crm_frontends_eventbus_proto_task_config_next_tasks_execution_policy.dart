import 'package:pulumi/pulumi.dart' as pulumi;

/// The policy dictating the execution of the next set of tasks for the current task.
enum EnterpriseCrmFrontendsEventbusProtoTaskConfigNextTasksExecutionPolicy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  runAllMatch("RUN_ALL_MATCH"),
  runFirstMatch("RUN_FIRST_MATCH");

  static EnterpriseCrmFrontendsEventbusProtoTaskConfigNextTasksExecutionPolicy
  fromValue(String value) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "RUN_ALL_MATCH" => .runAllMatch,
    "RUN_FIRST_MATCH" => .runFirstMatch,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmFrontendsEventbusProtoTaskConfigNextTasksExecutionPolicy value: $value',
    ),
  };
}
