import 'package:pulumi/pulumi.dart' as pulumi;

/// Status of the certificate
enum CertificateCertificateStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  stateUnspecified("STATE_UNSPECIFIED"),
  active("ACTIVE"),
  expired("EXPIRED");

  static CertificateCertificateStatus fromValue(String value) =>
      switch (value) {
        "STATE_UNSPECIFIED" => .stateUnspecified,
        "ACTIVE" => .active,
        "EXPIRED" => .expired,
        _ => throw ArgumentError(
          'Unknown CertificateCertificateStatus value: $value',
        ),
      };
}
