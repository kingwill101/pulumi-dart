import 'package:pulumi/pulumi.dart' as pulumi;

/// The stack type for this VPN gateway to identify the IP protocols that are enabled. Possible values are: IPV4_ONLY, IPV4_IPV6. If not specified, IPV4_ONLY will be used.
enum VpnGatewayStackType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ipv4Ipv6("IPV4_IPV6"),
  ipv4Only("IPV4_ONLY"),
  ipv6Only("IPV6_ONLY");

  static VpnGatewayStackType fromValue(String value) => switch (value) {
    "IPV4_IPV6" => .ipv4Ipv6,
    "IPV4_ONLY" => .ipv4Only,
    "IPV6_ONLY" => .ipv6Only,
    _ => throw ArgumentError('Unknown VpnGatewayStackType value: $value'),
  };
}
