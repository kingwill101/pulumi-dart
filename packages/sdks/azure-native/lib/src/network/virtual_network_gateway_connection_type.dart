import 'package:pulumi/pulumi.dart' as pulumi;

/// Gateway connection type.
enum VirtualNetworkGatewayConnectionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIPsec("IPsec"),
  valueVnet2Vnet("Vnet2Vnet"),
  valueExpressRoute("ExpressRoute"),
  valueVPNClient("VPNClient");

  static VirtualNetworkGatewayConnectionType fromValue(String value) =>
      switch (value) {
        "IPsec" => .valueIPsec,
        "Vnet2Vnet" => .valueVnet2Vnet,
        "ExpressRoute" => .valueExpressRoute,
        "VPNClient" => .valueVPNClient,
        _ => throw ArgumentError(
          'Unknown VirtualNetworkGatewayConnectionType value: $value',
        ),
      };
}
