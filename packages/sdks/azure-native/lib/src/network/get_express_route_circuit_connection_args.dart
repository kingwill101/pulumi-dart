// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_express_route_circuit_connection_args_doc}
/// Arguments for getExpressRouteCircuitConnection.
/// {@endtemplate}
/// {@macro pulumi_network_get_express_route_circuit_connection_args_doc}
class const GetExpressRouteCircuitConnectionArgs({
  /// The name of the express route circuit.
  required final pulumi.Input<String> circuitName,

  /// The name of the express route circuit connection.
  required final pulumi.Input<String> connectionName,

  /// The name of the peering.
  required final pulumi.Input<String> peeringName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'circuitName': circuitName,
      'connectionName': connectionName,
      'peeringName': peeringName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      circuitName: pulumi.decodeInput(map['circuitName'], pulumi.decodeString),
      connectionName: pulumi.decodeInput(
        map['connectionName'],
        pulumi.decodeString,
      ),
      peeringName: pulumi.decodeInput(map['peeringName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
