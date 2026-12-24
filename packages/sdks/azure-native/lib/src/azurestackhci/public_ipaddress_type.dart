import 'package:pulumi/pulumi.dart' as pulumi;

/// Whether the public IP is v4 or v6. Defaults to IPv4
enum PublicIPAddressType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  iPv4("IPv4"),
  iPv6("IPv6");

  static PublicIPAddressType fromValue(String value) => switch (value) {
    "IPv4" => .iPv4,
    "IPv6" => .iPv6,
    _ => throw ArgumentError('Unknown PublicIPAddressType value: $value'),
  };
}
