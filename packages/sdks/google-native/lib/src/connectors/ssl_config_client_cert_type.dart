import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Client Cert (PEM/JKS/.. etc.)
enum SslConfigClientCertType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  certTypeUnspecified("CERT_TYPE_UNSPECIFIED"),
  pem("PEM");

  static SslConfigClientCertType fromValue(String value) => switch (value) {
    "CERT_TYPE_UNSPECIFIED" => .certTypeUnspecified,
    "PEM" => .pem,
    _ => throw ArgumentError('Unknown SslConfigClientCertType value: $value'),
  };
}
