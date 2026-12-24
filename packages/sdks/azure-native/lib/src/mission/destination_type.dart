import 'package:pulumi/pulumi.dart' as pulumi;

/// Destination Type.
enum DestinationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fQDN("FQDN"),
  fQDNTag("FQDNTag"),
  iPAddress("IPAddress"),
  privateNetwork("PrivateNetwork");

  static DestinationType fromValue(String value) => switch (value) {
    "FQDN" => .fQDN,
    "FQDNTag" => .fQDNTag,
    "IPAddress" => .iPAddress,
    "PrivateNetwork" => .privateNetwork,
    _ => throw ArgumentError('Unknown DestinationType value: $value'),
  };
}
