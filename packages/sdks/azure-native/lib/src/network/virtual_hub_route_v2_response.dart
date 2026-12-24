// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// VirtualHubRouteTableV2 route.
class const VirtualHubRouteV2Response({
  /// The type of destinations.
  final pulumi.Input<String?>? destinationType,

  /// List of all destinations.
  final pulumi.Input<List<String>?>? destinations,

  /// The type of next hops.
  final pulumi.Input<String?>? nextHopType,

  /// NextHops ip address.
  final pulumi.Input<List<String>?>? nextHops,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationType': ?destinationType,
      'destinations': ?destinations,
      'nextHopType': ?nextHopType,
      'nextHops': ?nextHops,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationType: pulumi.decodeOptionalInput(
        map['destinationType'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeOptionalInput(
        map['destinations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nextHopType: pulumi.decodeOptionalInput(
        map['nextHopType'],
        pulumi.decodeString,
      ),
      nextHops: pulumi.decodeOptionalInput(
        map['nextHops'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
