import 'package:pulumi/pulumi.dart' as pulumi;

/// Traffic type of gateway load balancer tunnel interface.
enum GatewayLoadBalancerTunnelInterfaceType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueInternal("Internal"),
  valueExternal("External");

  static GatewayLoadBalancerTunnelInterfaceType fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "Internal" => .valueInternal,
        "External" => .valueExternal,
        _ => throw ArgumentError(
          'Unknown GatewayLoadBalancerTunnelInterfaceType value: $value',
        ),
      };
}
