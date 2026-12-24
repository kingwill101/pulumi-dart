import 'package:pulumi/pulumi.dart' as pulumi;

/// The stack type for this network interface. To assign only IPv4 addresses, use IPV4_ONLY. To assign both IPv4 and IPv6 addresses, use IPV4_IPV6. If not specified, IPV4_ONLY is used. This field can be both set at instance creation and update network interface operations.
enum NetworkInterfaceStackType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ipv4Ipv6("IPV4_IPV6"),
  ipv4Only("IPV4_ONLY"),
  ipv6Only("IPV6_ONLY");

  static NetworkInterfaceStackType fromValue(String value) => switch (value) {
    "IPV4_IPV6" => .ipv4Ipv6,
    "IPV4_ONLY" => .ipv4Only,
    "IPV6_ONLY" => .ipv6Only,
    _ => throw ArgumentError('Unknown NetworkInterfaceStackType value: $value'),
  };
}
