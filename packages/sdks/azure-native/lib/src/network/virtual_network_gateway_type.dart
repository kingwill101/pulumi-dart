import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of this virtual network gateway.
enum VirtualNetworkGatewayType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVpn("Vpn"),
  valueExpressRoute("ExpressRoute"),
  valueLocalGateway("LocalGateway");

  static VirtualNetworkGatewayType fromValue(String value) => switch (value) {
    "Vpn" => .valueVpn,
    "ExpressRoute" => .valueExpressRoute,
    "LocalGateway" => .valueLocalGateway,
    _ => throw ArgumentError('Unknown VirtualNetworkGatewayType value: $value'),
  };
}
