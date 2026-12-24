import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether connections to this port should be secured using TLS. The value of this field determines how TLS is enforced. This can be set to one of the following values: DISABLE: Do not setup a TLS connection to the backends. SIMPLE: Originate a TLS connection to the backends. MUTUAL: Secure connections to the backends using mutual TLS by presenting client certificates for authentication.
enum ClientTlsSettingsMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disable("DISABLE"),
  invalid("INVALID"),
  mutual("MUTUAL"),
  simple("SIMPLE");

  static ClientTlsSettingsMode fromValue(String value) => switch (value) {
    "DISABLE" => .disable,
    "INVALID" => .invalid,
    "MUTUAL" => .mutual,
    "SIMPLE" => .simple,
    _ => throw ArgumentError('Unknown ClientTlsSettingsMode value: $value'),
  };
}
