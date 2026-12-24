import 'package:pulumi/pulumi.dart' as pulumi;

/// The message type.
enum MessageType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  jobStateChanged("JOB_STATE_CHANGED"),
  taskStateChanged("TASK_STATE_CHANGED");

  static MessageType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "JOB_STATE_CHANGED" => .jobStateChanged,
    "TASK_STATE_CHANGED" => .taskStateChanged,
    _ => throw ArgumentError('Unknown MessageType value: $value'),
  };
}
