import 'package:pulumi/pulumi.dart' as pulumi;

/// Mode of TLS server certificate management.
enum TlsCertMethodMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  automatic("Automatic"),
  manual("Manual");

  static TlsCertMethodMode fromValue(String value) => switch (value) {
    "Automatic" => .automatic,
    "Manual" => .manual,
    _ => throw ArgumentError('Unknown TlsCertMethodMode value: $value'),
  };
}
