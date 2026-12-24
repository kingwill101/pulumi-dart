import 'package:pulumi/pulumi.dart' as pulumi;

/// Protect LDAP communication using SSL certificate (LDAPS)
enum SslEnum(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  enabled("Enabled"),
  disabled("Disabled");

  static SslEnum fromValue(String value) => switch (value) {
    "Enabled" => .enabled,
    "Disabled" => .disabled,
    _ => throw ArgumentError('Unknown SslEnum value: $value'),
  };
}
