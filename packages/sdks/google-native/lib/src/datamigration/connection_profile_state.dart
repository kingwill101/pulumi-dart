import 'package:pulumi/pulumi.dart' as pulumi;

/// The current connection profile state (e.g. DRAFT, READY, or FAILED).
enum ConnectionProfileState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  draft("DRAFT"),
  creating("CREATING"),
  ready("READY"),
  updating("UPDATING"),
  deleting("DELETING"),
  deleted("DELETED"),
  failed("FAILED");

  static ConnectionProfileState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "DRAFT" => .draft,
    "CREATING" => .creating,
    "READY" => .ready,
    "UPDATING" => .updating,
    "DELETING" => .deleting,
    "DELETED" => .deleted,
    "FAILED" => .failed,
    _ => throw ArgumentError('Unknown ConnectionProfileState value: $value'),
  };
}
