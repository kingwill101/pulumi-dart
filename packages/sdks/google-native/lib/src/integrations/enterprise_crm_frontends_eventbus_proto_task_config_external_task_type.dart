import 'package:pulumi/pulumi.dart' as pulumi;

enum EnterpriseCrmFrontendsEventbusProtoTaskConfigExternalTaskType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  externalTaskTypeUnspecified("EXTERNAL_TASK_TYPE_UNSPECIFIED"),
  normalTask("NORMAL_TASK"),
  errorTask("ERROR_TASK");

  static EnterpriseCrmFrontendsEventbusProtoTaskConfigExternalTaskType
  fromValue(String value) => switch (value) {
    "EXTERNAL_TASK_TYPE_UNSPECIFIED" => .externalTaskTypeUnspecified,
    "NORMAL_TASK" => .normalTask,
    "ERROR_TASK" => .errorTask,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmFrontendsEventbusProtoTaskConfigExternalTaskType value: $value',
    ),
  };
}
