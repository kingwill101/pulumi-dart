import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates whether connections should be secured using TLS. The value of this field determines how TLS is enforced. This field can be set to one of the following: - SIMPLE Secure connections with standard TLS semantics. - MUTUAL Secure connections to the backends using mutual TLS by presenting client certificates for authentication.
enum ServerTlsSettingsTlsMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  invalid("INVALID"),
  mutual("MUTUAL"),
  simple("SIMPLE");

  static ServerTlsSettingsTlsMode fromValue(String value) => switch (value) {
    "INVALID" => .invalid,
    "MUTUAL" => .mutual,
    "SIMPLE" => .simple,
    _ => throw ArgumentError('Unknown ServerTlsSettingsTlsMode value: $value'),
  };
}
