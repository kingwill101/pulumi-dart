import 'package:pulumi/pulumi.dart' as pulumi;

/// The IP family of the gateway IPs for the HA-VPN gateway interfaces. If not specified, IPV4 will be used.
enum VpnGatewayGatewayIpVersionComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ipv4("IPV4"),
  ipv6("IPV6");

  static VpnGatewayGatewayIpVersionComputeBeta fromValue(String value) =>
      switch (value) {
        "IPV4" => .ipv4,
        "IPV6" => .ipv6,
        _ => throw ArgumentError(
          'Unknown VpnGatewayGatewayIpVersionComputeBeta value: $value',
        ),
      };
}
