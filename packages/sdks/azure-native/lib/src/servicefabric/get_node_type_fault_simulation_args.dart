// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicefabric_get_node_type_fault_simulation_args_doc}
/// Arguments for getNodeTypeFaultSimulation.
/// {@endtemplate}
/// {@macro pulumi_servicefabric_get_node_type_fault_simulation_args_doc}
class const GetNodeTypeFaultSimulationArgs({
  /// The name of the cluster resource.
  required final pulumi.Input<String> clusterName,

  /// The name of the node type.
  required final pulumi.Input<String> nodeTypeName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// unique identifier for the fault simulation.
  required final pulumi.Input<String> simulationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterName': clusterName,
      'nodeTypeName': nodeTypeName,
      'resourceGroupName': resourceGroupName,
      'simulationId': simulationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      nodeTypeName: pulumi.decodeInput(
        map['nodeTypeName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      simulationId: pulumi.decodeInput(
        map['simulationId'],
        pulumi.decodeString,
      ),
    );
  }
}
