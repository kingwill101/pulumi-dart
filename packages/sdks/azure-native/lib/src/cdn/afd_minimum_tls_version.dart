import 'package:pulumi/pulumi.dart' as pulumi;

/// TLS protocol version that will be used for Https when cipherSuiteSetType is Customized.
enum AfdMinimumTlsVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTLS10("TLS10"),
  valueTLS12("TLS12"),
  valueTLS13("TLS13");

  static AfdMinimumTlsVersion fromValue(String value) => switch (value) {
    "TLS10" => .valueTLS10,
    "TLS12" => .valueTLS12,
    "TLS13" => .valueTLS13,
    _ => throw ArgumentError('Unknown AfdMinimumTlsVersion value: $value'),
  };
}
