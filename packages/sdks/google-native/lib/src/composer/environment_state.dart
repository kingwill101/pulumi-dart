import 'package:pulumi/pulumi.dart' as pulumi;

/// The current state of the environment.
enum EnvironmentState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  creating("CREATING"),
  running("RUNNING"),
  updating("UPDATING"),
  deleting("DELETING"),
  error("ERROR");

  static EnvironmentState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "CREATING" => .creating,
    "RUNNING" => .running,
    "UPDATING" => .updating,
    "DELETING" => .deleting,
    "ERROR" => .error,
    _ => throw ArgumentError('Unknown EnvironmentState value: $value'),
  };
}
