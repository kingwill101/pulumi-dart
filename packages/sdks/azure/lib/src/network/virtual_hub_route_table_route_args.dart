// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_virtual_hub_route_table_route_virtual_hub_route_table_route_args_doc}
/// The set of arguments for VirtualHubRouteTableRoute.
/// {@endtemplate}
/// {@macro pulumi_network_virtual_hub_route_table_route_virtual_hub_route_table_route_args_doc}
class const VirtualHubRouteTableRouteArgs({
  /// A list of destination addresses for this route.
  required final pulumi.Input<List<String>> destinations,

  /// The type of destinations. Possible values are `CIDR`, `ResourceId` and `Service`.
  required final pulumi.Input<String> destinationsType,

  /// The name which should be used for this route. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The next hop's resource ID.
  required final pulumi.Input<String> nextHop,

  /// The type of next hop. Currently the only possible value is `ResourceId`. Defaults to `ResourceId`.
  final pulumi.Input<String?>? nextHopType,

  /// The ID of the Virtual Hub Route Table to link this route to. Changing this forces a new resource to be created.
  required final pulumi.Input<String> routeTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': destinations,
      'destinationsType': destinationsType,
      'name': ?name,
      'nextHop': nextHop,
      'nextHopType': ?nextHopType,
      'routeTableId': routeTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationsType: pulumi.decodeInput(
        map['destinationsType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextHop: pulumi.decodeInput(map['nextHop'], pulumi.decodeString),
      nextHopType: pulumi.decodeOptionalInput(
        map['nextHopType'],
        pulumi.decodeString,
      ),
      routeTableId: pulumi.decodeInput(
        map['routeTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
