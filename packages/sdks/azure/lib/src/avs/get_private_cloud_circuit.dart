// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetPrivateCloudCircuit({
  /// The ID of the ExpressRoute Circuit.
  required final pulumi.Input<String> expressRouteId,

  /// The ID of the ExpressRoute Circuit private peering.
  required final pulumi.Input<String> expressRoutePrivatePeeringId,

  /// The CIDR of the primary subnet.
  required final pulumi.Input<String> primarySubnetCidr,

  /// The CIDR of the secondary subnet.
  required final pulumi.Input<String> secondarySubnetCidr,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressRouteId': expressRouteId,
      'expressRoutePrivatePeeringId': expressRoutePrivatePeeringId,
      'primarySubnetCidr': primarySubnetCidr,
      'secondarySubnetCidr': secondarySubnetCidr,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressRouteId: pulumi.decodeInput(
        map['expressRouteId'],
        pulumi.decodeString,
      ),
      expressRoutePrivatePeeringId: pulumi.decodeInput(
        map['expressRoutePrivatePeeringId'],
        pulumi.decodeString,
      ),
      primarySubnetCidr: pulumi.decodeInput(
        map['primarySubnetCidr'],
        pulumi.decodeString,
      ),
      secondarySubnetCidr: pulumi.decodeInput(
        map['secondarySubnetCidr'],
        pulumi.decodeString,
      ),
    );
  }
}
