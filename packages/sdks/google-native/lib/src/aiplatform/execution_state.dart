import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of this Execution. This is a property of the Execution, and does not imply or capture any ongoing process. This property is managed by clients (such as Vertex AI Pipelines) and the system does not prescribe or check the validity of state transitions.
enum ExecutionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  new_("NEW"),
  running("RUNNING"),
  complete("COMPLETE"),
  failed("FAILED"),
  cached("CACHED"),
  cancelled("CANCELLED");

  static ExecutionState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "NEW" => .new_,
    "RUNNING" => .running,
    "COMPLETE" => .complete,
    "FAILED" => .failed,
    "CACHED" => .cached,
    "CANCELLED" => .cancelled,
    _ => throw ArgumentError('Unknown ExecutionState value: $value'),
  };
}
