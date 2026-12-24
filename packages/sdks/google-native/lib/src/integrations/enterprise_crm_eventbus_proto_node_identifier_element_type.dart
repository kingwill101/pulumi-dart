import 'package:pulumi/pulumi.dart' as pulumi;

/// Destination node where the edge ends. It can only be a task config.
enum EnterpriseCrmEventbusProtoNodeIdentifierElementType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  unknownType("UNKNOWN_TYPE"),
  taskConfig("TASK_CONFIG"),
  triggerConfig("TRIGGER_CONFIG");

  static EnterpriseCrmEventbusProtoNodeIdentifierElementType fromValue(
    String value,
  ) => switch (value) {
    "UNKNOWN_TYPE" => .unknownType,
    "TASK_CONFIG" => .taskConfig,
    "TRIGGER_CONFIG" => .triggerConfig,
    _ => throw ArgumentError(
      'Unknown EnterpriseCrmEventbusProtoNodeIdentifierElementType value: $value',
    ),
  };
}
