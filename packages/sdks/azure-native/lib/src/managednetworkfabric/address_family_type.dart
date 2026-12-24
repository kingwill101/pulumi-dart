import 'package:pulumi/pulumi.dart' as pulumi;

/// AddressFamilyType. This parameter decides whether the given ipv4 or ipv6 route policy.
enum AddressFamilyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPv4("IPv4"),
  valueIPv6("IPv6");

  static AddressFamilyType fromValue(String value) => switch (value) {
    "IPv4" => .valueIPv4,
    "IPv6" => .valueIPv6,
    _ => throw ArgumentError('Unknown AddressFamilyType value: $value'),
  };
}
