import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. Specifies how the Certificate's identity fields are to be decided. If this is omitted, the `DEFAULT` subject mode will be used.
enum CertificateSubjectMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  subjectRequestModeUnspecified("SUBJECT_REQUEST_MODE_UNSPECIFIED"),
  default_("DEFAULT"),
  reflectedSpiffe("REFLECTED_SPIFFE");

  static CertificateSubjectMode fromValue(String value) => switch (value) {
    "SUBJECT_REQUEST_MODE_UNSPECIFIED" => .subjectRequestModeUnspecified,
    "DEFAULT" => .default_,
    "REFLECTED_SPIFFE" => .reflectedSpiffe,
    _ => throw ArgumentError('Unknown CertificateSubjectMode value: $value'),
  };
}
