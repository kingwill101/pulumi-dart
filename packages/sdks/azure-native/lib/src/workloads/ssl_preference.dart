import 'package:pulumi/pulumi.dart' as pulumi;

/// Gets or sets certificate preference if secure communication is enabled.
enum SslPreference(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("Disabled"),
  rootCertificate("RootCertificate"),
  serverCertificate("ServerCertificate");

  static SslPreference fromValue(String value) => switch (value) {
    "Disabled" => .disabled,
    "RootCertificate" => .rootCertificate,
    "ServerCertificate" => .serverCertificate,
    _ => throw ArgumentError('Unknown SslPreference value: $value'),
  };
}
