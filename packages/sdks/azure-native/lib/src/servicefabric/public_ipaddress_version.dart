import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether the IP configuration's public IP is IPv4 or IPv6. Default is IPv4.
enum PublicIPAddressVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPv4("IPv4"),
  valueIPv6("IPv6");

  static PublicIPAddressVersion fromValue(String value) => switch (value) {
    "IPv4" => .valueIPv4,
    "IPv6" => .valueIPv6,
    _ => throw ArgumentError('Unknown PublicIPAddressVersion value: $value'),
  };
}
