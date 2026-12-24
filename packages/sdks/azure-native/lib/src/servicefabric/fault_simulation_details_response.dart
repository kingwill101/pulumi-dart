// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_type_fault_simulation_response.dart';
import 'zone_fault_simulation_content_response.dart';

/// Details for Fault Simulation.
class const FaultSimulationDetailsResponse({
  /// unique identifier for the cluster resource.
  final pulumi.Input<String?>? clusterId,

  /// List of node type simulations associated with the cluster fault simulation.
  final pulumi.Input<List<NodeTypeFaultSimulationResponse>?>?
  nodeTypeFaultSimulation,

  /// unique identifier for the operation associated with the fault simulation.
  final pulumi.Input<String?>? operationId,

  /// Fault simulation parameters.
  final pulumi.Input<ZoneFaultSimulationContentResponse?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': ?clusterId,
      'nodeTypeFaultSimulation':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeTypeFaultSimulationResponse>,
            List<Map<String, dynamic>>
          >(
            nodeTypeFaultSimulation,
            (value) =>
                pulumi.Input.encodeList<
                  NodeTypeFaultSimulationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'operationId': ?operationId,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneFaultSimulationContentResponse,
            Map<String, dynamic>
          >(parameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      nodeTypeFaultSimulation: pulumi.decodeOptionalInput(
        map['nodeTypeFaultSimulation'],
        (value) => pulumi.decodeObjectList(
          value,
          NodeTypeFaultSimulationResponse.fromMap,
        ),
      ),
      operationId: pulumi.decodeOptionalInput(
        map['operationId'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalObjectInput(
        map['parameters'],
        ZoneFaultSimulationContentResponse.fromMap,
      ),
    );
  }
}
