import 'package:pulumi/pulumi.dart' as pulumi;

/// The detailed state of a trial.
enum TrialState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  requested("REQUESTED"),
  active("ACTIVE"),
  completed("COMPLETED"),
  stopping("STOPPING");

  static TrialState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "REQUESTED" => .requested,
    "ACTIVE" => .active,
    "COMPLETED" => .completed,
    "STOPPING" => .stopping,
    _ => throw ArgumentError('Unknown TrialState value: $value'),
  };
}
