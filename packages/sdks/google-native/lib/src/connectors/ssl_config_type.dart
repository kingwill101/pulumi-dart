import 'package:pulumi/pulumi.dart' as pulumi;

/// Controls the ssl type for the given connector version.
enum SslConfigType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sslTypeUnspecified("SSL_TYPE_UNSPECIFIED"),
  tls("TLS"),
  mtls("MTLS");

  static SslConfigType fromValue(String value) => switch (value) {
    "SSL_TYPE_UNSPECIFIED" => .sslTypeUnspecified,
    "TLS" => .tls,
    "MTLS" => .mtls,
    _ => throw ArgumentError('Unknown SslConfigType value: $value'),
  };
}
