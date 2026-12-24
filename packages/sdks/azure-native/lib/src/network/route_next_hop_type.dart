import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of Azure hop the packet should be sent to.
enum RouteNextHopType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVirtualNetworkGateway("VirtualNetworkGateway"),
  valueVnetLocal("VnetLocal"),
  valueInternet("Internet"),
  valueVirtualAppliance("VirtualAppliance"),
  valueNone("None");

  static RouteNextHopType fromValue(String value) => switch (value) {
    "VirtualNetworkGateway" => .valueVirtualNetworkGateway,
    "VnetLocal" => .valueVnetLocal,
    "Internet" => .valueInternet,
    "VirtualAppliance" => .valueVirtualAppliance,
    "None" => .valueNone,
    _ => throw ArgumentError('Unknown RouteNextHopType value: $value'),
  };
}
