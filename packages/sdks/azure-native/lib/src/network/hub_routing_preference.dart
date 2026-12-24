import 'package:pulumi/pulumi.dart' as pulumi;

/// The hubRoutingPreference of this VirtualHub.
enum HubRoutingPreference(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueExpressRoute("ExpressRoute"),
  valueVpnGateway("VpnGateway"),
  valueASPath("ASPath");

  static HubRoutingPreference fromValue(String value) => switch (value) {
    "ExpressRoute" => .valueExpressRoute,
    "VpnGateway" => .valueVpnGateway,
    "ASPath" => .valueASPath,
    _ => throw ArgumentError('Unknown HubRoutingPreference value: $value'),
  };
}
