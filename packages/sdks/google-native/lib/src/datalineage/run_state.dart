import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The state of the run.
enum RunState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("UNKNOWN"),
  started("STARTED"),
  completed("COMPLETED"),
  failed("FAILED"),
  aborted("ABORTED");

  static RunState fromValue(String value) => switch (value) {
    "UNKNOWN" => .unknown,
    "STARTED" => .started,
    "COMPLETED" => .completed,
    "FAILED" => .failed,
    "ABORTED" => .aborted,
    _ => throw ArgumentError('Unknown RunState value: $value'),
  };
}
