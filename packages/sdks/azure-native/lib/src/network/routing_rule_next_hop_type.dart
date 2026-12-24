import 'package:pulumi/pulumi.dart' as pulumi;

/// Next hop type.
enum RoutingRuleNextHopType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInternet("Internet"),
  valueNoNextHop("NoNextHop"),
  valueVirtualAppliance("VirtualAppliance"),
  valueVirtualNetworkGateway("VirtualNetworkGateway"),
  valueVnetLocal("VnetLocal");

  static RoutingRuleNextHopType fromValue(String value) => switch (value) {
    "Internet" => .valueInternet,
    "NoNextHop" => .valueNoNextHop,
    "VirtualAppliance" => .valueVirtualAppliance,
    "VirtualNetworkGateway" => .valueVirtualNetworkGateway,
    "VnetLocal" => .valueVnetLocal,
    _ => throw ArgumentError('Unknown RoutingRuleNextHopType value: $value'),
  };
}
