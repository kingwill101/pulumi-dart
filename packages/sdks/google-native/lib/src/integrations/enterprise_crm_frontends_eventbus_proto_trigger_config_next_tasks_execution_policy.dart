import 'package:pulumi/pulumi.dart' as pulumi;

/// Dictates how next tasks will be executed.
enum EnterpriseCrmFrontendsEventbusProtoTriggerConfigNextTasksExecutionPolicy(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unspecified("UNSPECIFIED"),
  runAllMatch("RUN_ALL_MATCH"),
  runFirstMatch("RUN_FIRST_MATCH");

  static EnterpriseCrmFrontendsEventbusProtoTriggerConfigNextTasksExecutionPolicy
  fromValue(String value) => switch (value) {
    "UNSPECIFIED" => .unspecified,
    "RUN_ALL_MATCH" => .runAllMatch,
    "RUN_FIRST_MATCH" => .runFirstMatch,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmFrontendsEventbusProtoTriggerConfigNextTasksExecutionPolicy value: $value',
    ),
  };
}
