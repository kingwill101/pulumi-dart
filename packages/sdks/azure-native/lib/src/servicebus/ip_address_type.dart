import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP address type for the namespace. Determines whether the namespace supports IPv4 only or both IPv4 and IPv6 (dual stack).
enum IpAddressType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  iPv4("IPv4"),
  dualStack("DualStack");

  static IpAddressType fromValue(String value) => switch (value) {
    "IPv4" => .iPv4,
    "DualStack" => .dualStack,
    _ => throw ArgumentError('Unknown IpAddressType value: $value'),
  };
}
