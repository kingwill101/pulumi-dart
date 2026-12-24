import 'package:pulumi/pulumi.dart' as pulumi;

/// The certificate format.
enum PublicKeyCertificateFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unspecifiedPublicKeyCertificateFormat(
    "UNSPECIFIED_PUBLIC_KEY_CERTIFICATE_FORMAT",
  ),
  x509CertificatePem("X509_CERTIFICATE_PEM");

  static PublicKeyCertificateFormat fromValue(String value) => switch (value) {
    "UNSPECIFIED_PUBLIC_KEY_CERTIFICATE_FORMAT" =>
      .unspecifiedPublicKeyCertificateFormat,
    "X509_CERTIFICATE_PEM" => .x509CertificatePem,
    _ => throw ArgumentError(
      'Unknown PublicKeyCertificateFormat value: $value',
    ),
  };
}
