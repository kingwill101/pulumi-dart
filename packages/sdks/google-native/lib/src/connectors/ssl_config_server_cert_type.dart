import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of Server Cert (PEM/JKS/.. etc.)
enum SslConfigServerCertType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  certTypeUnspecified("CERT_TYPE_UNSPECIFIED"),
  pem("PEM");

  static SslConfigServerCertType fromValue(String value) => switch (value) {
    "CERT_TYPE_UNSPECIFIED" => .certTypeUnspecified,
    "PEM" => .pem,
    _ => throw ArgumentError('Unknown SslConfigServerCertType value: $value'),
  };
}
