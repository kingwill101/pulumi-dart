import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines the type of the task
enum EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  task("TASK"),
  asisTemplate("ASIS_TEMPLATE"),
  ioTemplate("IO_TEMPLATE");

  static EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskType fromValue(
    String value,
  ) => switch (value) {
    "TASK" => .task,
    "ASIS_TEMPLATE" => .asisTemplate,
    "IO_TEMPLATE" => .ioTemplate,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmFrontendsEventbusProtoTaskConfigTaskType value: $value',
    ),
  };
}
