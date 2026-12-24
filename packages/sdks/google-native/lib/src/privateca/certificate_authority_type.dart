import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Immutable. The Type of this CertificateAuthority.
enum CertificateAuthorityType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  selfSigned("SELF_SIGNED"),
  subordinate("SUBORDINATE");

  static CertificateAuthorityType fromValue(String value) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "SELF_SIGNED" => .selfSigned,
    "SUBORDINATE" => .subordinate,
    _ => throw ArgumentError('Unknown CertificateAuthorityType value: $value'),
  };
}
