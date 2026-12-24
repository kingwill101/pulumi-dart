import 'package:pulumi/pulumi.dart' as pulumi;

/// Enforce a minimal Tls version for the server.
enum MinimalTlsVersionEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueTLS10("TLS1_0"),
  valueTLS11("TLS1_1"),
  valueTLS12("TLS1_2"),
  valueTLSEnforcementDisabled("TLSEnforcementDisabled");

  static MinimalTlsVersionEnum fromValue(String value) => switch (value) {
    "TLS1_0" => .valueTLS10,
    "TLS1_1" => .valueTLS11,
    "TLS1_2" => .valueTLS12,
    "TLSEnforcementDisabled" => .valueTLSEnforcementDisabled,
    _ => throw ArgumentError('Unknown MinimalTlsVersionEnum value: $value'),
  };
}
