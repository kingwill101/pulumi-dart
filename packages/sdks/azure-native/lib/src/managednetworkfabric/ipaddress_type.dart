import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of IP Address. IPv4 or IPv6
enum IPAddressType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPv4("IPv4"),
  valueIPv6("IPv6");

  static IPAddressType fromValue(String value) => switch (value) {
    "IPv4" => .valueIPv4,
    "IPv6" => .valueIPv6,
    _ => throw ArgumentError('Unknown IPAddressType value: $value'),
  };
}
