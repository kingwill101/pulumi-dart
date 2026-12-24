import 'package:pulumi/pulumi.dart' as pulumi;

/// The execution state of the ScanRun.
enum ScanRunExecutionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  executionStateUnspecified("EXECUTION_STATE_UNSPECIFIED"),
  queued("QUEUED"),
  scanning("SCANNING"),
  finished("FINISHED");

  static ScanRunExecutionState fromValue(String value) => switch (value) {
    "EXECUTION_STATE_UNSPECIFIED" => .executionStateUnspecified,
    "QUEUED" => .queued,
    "SCANNING" => .scanning,
    "FINISHED" => .finished,
    _ => throw ArgumentError('Unknown ScanRunExecutionState value: $value'),
  };
}
