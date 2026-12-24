import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Indicates the current state of this Consent.
enum ConsentState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  active("ACTIVE"),
  archived("ARCHIVED"),
  revoked("REVOKED"),
  draft("DRAFT"),
  rejected("REJECTED");

  static ConsentState fromValue(String value) => switch (value) {
    "STATE_UNSPECIFIED" => .stateUnspecified,
    "ACTIVE" => .active,
    "ARCHIVED" => .archived,
    "REVOKED" => .revoked,
    "DRAFT" => .draft,
    "REJECTED" => .rejected,
    _ => throw ArgumentError('Unknown ConsentState value: $value'),
  };
}
