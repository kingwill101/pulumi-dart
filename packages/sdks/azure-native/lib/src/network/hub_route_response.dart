// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RouteTable route.
class const HubRouteResponse({
  /// The type of destinations (eg: CIDR, ResourceId, Service).
  required final pulumi.Input<String> destinationType,

  /// List of all destinations.
  required final pulumi.Input<List<String>> destinations,

  /// The name of the Route that is unique within a RouteTable. This name can be used to access this route.
  required final pulumi.Input<String> name,

  /// NextHop resource ID.
  required final pulumi.Input<String> nextHop,

  /// The type of next hop (eg: ResourceId).
  required final pulumi.Input<String> nextHopType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationType': destinationType,
      'destinations': destinations,
      'name': name,
      'nextHop': nextHop,
      'nextHopType': nextHopType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationType: pulumi.decodeInput(
        map['destinationType'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nextHop: pulumi.decodeInput(map['nextHop'], pulumi.decodeString),
      nextHopType: pulumi.decodeInput(map['nextHopType'], pulumi.decodeString),
    );
  }
}
