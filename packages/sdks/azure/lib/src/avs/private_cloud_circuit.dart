// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrivateCloudCircuit({
  /// The ID of the ExpressRoute Circuit.
  final pulumi.Input<String?>? expressRouteId,

  /// The ID of the ExpressRoute Circuit private peering.
  final pulumi.Input<String?>? expressRoutePrivatePeeringId,

  /// The CIDR of the primary subnet.
  final pulumi.Input<String?>? primarySubnetCidr,

  /// The CIDR of the secondary subnet.
  final pulumi.Input<String?>? secondarySubnetCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressRouteId': ?expressRouteId,
      'expressRoutePrivatePeeringId': ?expressRoutePrivatePeeringId,
      'primarySubnetCidr': ?primarySubnetCidr,
      'secondarySubnetCidr': ?secondarySubnetCidr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressRouteId: pulumi.decodeOptionalInput(
        map['expressRouteId'],
        pulumi.decodeString,
      ),
      expressRoutePrivatePeeringId: pulumi.decodeOptionalInput(
        map['expressRoutePrivatePeeringId'],
        pulumi.decodeString,
      ),
      primarySubnetCidr: pulumi.decodeOptionalInput(
        map['primarySubnetCidr'],
        pulumi.decodeString,
      ),
      secondarySubnetCidr: pulumi.decodeOptionalInput(
        map['secondarySubnetCidr'],
        pulumi.decodeString,
      ),
    );
  }
}
