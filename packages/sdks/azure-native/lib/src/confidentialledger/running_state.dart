import 'package:pulumi/pulumi.dart' as pulumi;

/// Object representing RunningState for Managed CCF.
enum RunningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActive("Active"),
  valuePaused("Paused"),
  valueUnknown("Unknown"),
  valuePausing("Pausing"),
  valueResuming("Resuming");

  static RunningState fromValue(String value) => switch (value) {
    "Active" => .valueActive,
    "Paused" => .valuePaused,
    "Unknown" => .valueUnknown,
    "Pausing" => .valuePausing,
    "Resuming" => .valueResuming,
    _ => throw ArgumentError('Unknown RunningState value: $value'),
  };
}
