// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The ExpressRoute circuit ID and the Auth Key are required for you to successfully deploy NFC service.
class const ExpressRouteConnectionInformationResponse({
  /// Authorization key for the circuit, must be of type Microsoft.Network/expressRouteCircuits/authorizations. The Auth Key is a mandatory attribute.
  required final pulumi.Input<String> expressRouteAuthorizationKey,

  /// The express route circuit Azure resource ID, must be of type Microsoft.Network/expressRouteCircuits/circuitName. The ExpressRoute Circuit is a mandatory attribute.
  required final pulumi.Input<String> expressRouteCircuitId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressRouteAuthorizationKey': expressRouteAuthorizationKey,
      'expressRouteCircuitId': expressRouteCircuitId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressRouteAuthorizationKey: pulumi.decodeInput(
        map['expressRouteAuthorizationKey'],
        pulumi.decodeString,
      ),
      expressRouteCircuitId: pulumi.decodeInput(
        map['expressRouteCircuitId'],
        pulumi.decodeString,
      ),
    );
  }
}
