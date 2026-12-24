import 'package:pulumi/pulumi.dart' as pulumi;

/// The new task state.
enum MessageNewTaskState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  pending("PENDING"),
  assigned("ASSIGNED"),
  running("RUNNING"),
  failed("FAILED"),
  succeeded("SUCCEEDED"),
  unexecuted("UNEXECUTED");

  static MessageNewTaskState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "PENDING" => .pending,
    "ASSIGNED" => .assigned,
    "RUNNING" => .running,
    "FAILED" => .failed,
    "SUCCEEDED" => .succeeded,
    "UNEXECUTED" => .unexecuted,
    _ => throw ArgumentError('Unknown MessageNewTaskState value: $value'),
  };
}
