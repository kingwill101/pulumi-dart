// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_expressroute_get_circuit_peering_get_circuit_peering_args_doc}
/// Arguments for getCircuitPeering.
/// {@endtemplate}
/// {@macro pulumi_expressroute_get_circuit_peering_get_circuit_peering_args_doc}
class const GetCircuitPeeringArgs({
  /// The name of the ExpressRoute Circuit in which to create the Peering. Changing this forces a new resource to be created.
  required final pulumi.Input<String> expressRouteCircuitName,

  /// The type of the ExpressRoute Circuit Peering. Acceptable values include `AzurePrivatePeering`, `AzurePublicPeering` and `MicrosoftPeering`.
  required final pulumi.Input<String> peeringType,

  /// The name of the resource group in which to create the Express Route Circuit Peering. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressRouteCircuitName': expressRouteCircuitName,
      'peeringType': peeringType,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressRouteCircuitName: pulumi.decodeInput(
        map['expressRouteCircuitName'],
        pulumi.decodeString,
      ),
      peeringType: pulumi.decodeInput(map['peeringType'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
