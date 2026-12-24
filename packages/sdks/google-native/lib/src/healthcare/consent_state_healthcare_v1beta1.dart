import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Indicates the current state of this Consent.
enum ConsentStateHealthcareV1beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  active("ACTIVE"),
  archived("ARCHIVED"),
  revoked("REVOKED"),
  draft("DRAFT"),
  rejected("REJECTED");

  static ConsentStateHealthcareV1beta1 fromValue(String value) =>
      switch (value) {
        "STATE_UNSPECIFIED" => .stateUnspecified,
        "ACTIVE" => .active,
        "ARCHIVED" => .archived,
        "REVOKED" => .revoked,
        "DRAFT" => .draft,
        "REJECTED" => .rejected,
        _ => throw ArgumentError(
          'Unknown ConsentStateHealthcareV1beta1 value: $value',
        ),
      };
}
