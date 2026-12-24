import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the certificate. Allowed values are `ServerSSLCertificate` and `ImagePullTrustedCA`
enum CertificateType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueServerSSLCertificate("ServerSSLCertificate"),
  valueImagePullTrustedCA("ImagePullTrustedCA");

  static CertificateType fromValue(String value) => switch (value) {
    "ServerSSLCertificate" => .valueServerSSLCertificate,
    "ImagePullTrustedCA" => .valueImagePullTrustedCA,
    _ => throw ArgumentError('Unknown CertificateType value: $value'),
  };
}
