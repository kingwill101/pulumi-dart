import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the auth config.
enum AuthConfigState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  valid("VALID"),
  invalid("INVALID"),
  softDeleted("SOFT_DELETED"),
  expired("EXPIRED"),
  unauthorized("UNAUTHORIZED"),
  unsupported("UNSUPPORTED");

  static AuthConfigState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "VALID" => .valid,
    "INVALID" => .invalid,
    "SOFT_DELETED" => .softDeleted,
    "EXPIRED" => .expired,
    "UNAUTHORIZED" => .unauthorized,
    "UNSUPPORTED" => .unsupported,
    _ => throw ArgumentError('Unknown AuthConfigState value: $value'),
  };
}
