import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Only an ENABLED SecurityAction is enforced. An ENABLED SecurityAction past its expiration time will not be enforced.
enum SecurityActionState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  enabled("ENABLED"),
  disabled("DISABLED");

  static SecurityActionState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "ENABLED" => .enabled,
    "DISABLED" => .disabled,
    _ => throw ArgumentError('Unknown SecurityActionState value: $value'),
  };
}
