import 'package:pulumi/pulumi.dart' as pulumi;

/// VPN authentication types enabled for the VpnServerConfiguration.
enum VpnAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCertificate("Certificate"),
  valueRadius("Radius"),
  valueAAD("AAD");

  static VpnAuthenticationType fromValue(String value) => switch (value) {
    "Certificate" => .valueCertificate,
    "Radius" => .valueRadius,
    "AAD" => .valueAAD,
    _ => throw ArgumentError('Unknown VpnAuthenticationType value: $value'),
  };
}
