import 'package:pulumi/pulumi.dart' as pulumi;

/// The execution state of the ScanRun.
enum ScanRunExecutionStateWebsecurityscannerV1beta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  executionStateUnspecified("EXECUTION_STATE_UNSPECIFIED"),
  queued("QUEUED"),
  scanning("SCANNING"),
  finished("FINISHED");

  static ScanRunExecutionStateWebsecurityscannerV1beta fromValue(
    String value,
  ) => switch (value) {
    "EXECUTION_STATE_UNSPECIFIED" => .executionStateUnspecified,
    "QUEUED" => .queued,
    "SCANNING" => .scanning,
    "FINISHED" => .finished,
    _ => throw ArgumentError(
      'Unknown ScanRunExecutionStateWebsecurityscannerV1beta value: $value',
    ),
  };
}
