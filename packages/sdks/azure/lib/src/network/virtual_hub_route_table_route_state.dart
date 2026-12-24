// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VirtualHubRouteTableRoute resources.
class const VirtualHubRouteTableRouteState({
  /// A list of destination addresses for this route.
  final pulumi.Input<List<String>?>? destinations,

  /// The type of destinations. Possible values are `CIDR`, `ResourceId` and `Service`.
  final pulumi.Input<String?>? destinationsType,

  /// The name which should be used for this route. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The next hop's resource ID.
  final pulumi.Input<String?>? nextHop,

  /// The type of next hop. Currently the only possible value is `ResourceId`. Defaults to `ResourceId`.
  final pulumi.Input<String?>? nextHopType,

  /// The ID of the Virtual Hub Route Table to link this route to. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? routeTableId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinations': ?destinations,
      'destinationsType': ?destinationsType,
      'name': ?name,
      'nextHop': ?nextHop,
      'nextHopType': ?nextHopType,
      'routeTableId': ?routeTableId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationsType: pulumi.decodeOptionalInput(
        map['destinationsType'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nextHop: pulumi.decodeOptionalInput(map['nextHop'], pulumi.decodeString),
      nextHopType: pulumi.decodeOptionalInput(
        map['nextHopType'],
        pulumi.decodeString,
      ),
      routeTableId: pulumi.decodeOptionalInput(
        map['routeTableId'],
        pulumi.decodeString,
      ),
    );
  }
}
