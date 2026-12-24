import 'package:pulumi/pulumi.dart' as pulumi;

/// The preferred gateway to route on-prem traffic
enum PreferredRoutingGateway(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueExpressRoute("ExpressRoute"),
  valueVpnGateway("VpnGateway"),
  valueNone("None");

  static PreferredRoutingGateway fromValue(String value) => switch (value) {
    "ExpressRoute" => .valueExpressRoute,
    "VpnGateway" => .valueVpnGateway,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown PreferredRoutingGateway value: $value'),
  };
}
