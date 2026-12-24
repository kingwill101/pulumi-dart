// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An ExpressRoute Circuit
class const CircuitResponse({
  /// Identifier of the ExpressRoute Circuit (Microsoft Colo only)
  required final pulumi.Input<String> expressRouteID,

  /// ExpressRoute Circuit private peering identifier
  required final pulumi.Input<String> expressRoutePrivatePeeringID,

  /// CIDR of primary subnet
  required final pulumi.Input<String> primarySubnet,

  /// CIDR of secondary subnet
  required final pulumi.Input<String> secondarySubnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressRouteID': expressRouteID,
      'expressRoutePrivatePeeringID': expressRoutePrivatePeeringID,
      'primarySubnet': primarySubnet,
      'secondarySubnet': secondarySubnet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressRouteID: pulumi.decodeInput(
        map['expressRouteID'],
        pulumi.decodeString,
      ),
      expressRoutePrivatePeeringID: pulumi.decodeInput(
        map['expressRoutePrivatePeeringID'],
        pulumi.decodeString,
      ),
      primarySubnet: pulumi.decodeInput(
        map['primarySubnet'],
        pulumi.decodeString,
      ),
      secondarySubnet: pulumi.decodeInput(
        map['secondarySubnet'],
        pulumi.decodeString,
      ),
    );
  }
}
