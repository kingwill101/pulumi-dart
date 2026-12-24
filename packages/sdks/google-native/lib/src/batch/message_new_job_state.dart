import 'package:pulumi/pulumi.dart' as pulumi;

/// The new job state.
enum MessageNewJobState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  queued("QUEUED"),
  scheduled("SCHEDULED"),
  running("RUNNING"),
  succeeded("SUCCEEDED"),
  failed("FAILED"),
  deletionInProgress("DELETION_IN_PROGRESS");

  static MessageNewJobState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "QUEUED" => .queued,
    "SCHEDULED" => .scheduled,
    "RUNNING" => .running,
    "SUCCEEDED" => .succeeded,
    "FAILED" => .failed,
    "DELETION_IN_PROGRESS" => .deletionInProgress,
    _ => throw ArgumentError('Unknown MessageNewJobState value: $value'),
  };
}
