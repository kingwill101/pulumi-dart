import 'package:pulumi/pulumi.dart' as pulumi;

/// The state of the index. Output only.
enum IndexState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  creating("CREATING"),
  ready("READY"),
  error("ERROR");

  static IndexState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "CREATING" => .creating,
    "READY" => .ready,
    "ERROR" => .error,
    _ => throw ArgumentError('Unknown IndexState value: $value'),
  };
}
