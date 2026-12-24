// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_express_route_circuit_args_doc}
/// Arguments for getExpressRouteCircuit.
/// {@endtemplate}
/// {@macro pulumi_network_get_express_route_circuit_args_doc}
class const GetExpressRouteCircuitArgs({
  /// The name of express route circuit.
  required final pulumi.Input<String> circuitName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'circuitName': circuitName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      circuitName: pulumi.decodeInput(map['circuitName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
