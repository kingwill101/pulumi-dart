import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol of gateway load balancer tunnel interface.
enum GatewayLoadBalancerTunnelProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueNative("Native"),
  valueVXLAN("VXLAN");

  static GatewayLoadBalancerTunnelProtocol fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "Native" => .valueNative,
        "VXLAN" => .valueVXLAN,
        _ => throw ArgumentError(
          'Unknown GatewayLoadBalancerTunnelProtocol value: $value',
        ),
      };
}
