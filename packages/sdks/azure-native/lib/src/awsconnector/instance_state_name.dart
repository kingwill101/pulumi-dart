import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum InstanceStateName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  pending("pending"),
  running("running"),
  shuttingDown("shutting-down"),
  stopped("stopped"),
  stopping("stopping"),
  terminated("terminated");

  static InstanceStateName fromValue(String value) => switch (value) {
    "pending" => .pending,
    "running" => .running,
    "shutting-down" => .shuttingDown,
    "stopped" => .stopped,
    "stopping" => .stopping,
    "terminated" => .terminated,
    _ => throw ArgumentError('Unknown InstanceStateName value: $value'),
  };
}
