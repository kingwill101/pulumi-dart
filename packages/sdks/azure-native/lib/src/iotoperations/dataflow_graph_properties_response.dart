// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_node_connection_response.dart';

/// DataflowGraph properties.
class DataflowGraphPropertiesResponse {
  /// The mode of the dataflow graph.
  final pulumi.Input<String?>? mode;

  /// List of connections between nodes in the dataflow graph.
  final pulumi.Input<List<DataflowGraphNodeConnectionResponse>> nodeConnections;

  /// List of nodes in the dataflow graph.
  final pulumi.Input<List<dynamic>> nodes;

  /// The provisioning state of the dataflow graph.
  final pulumi.Input<String> provisioningState;

  /// Disk persistence mode.
  final pulumi.Input<String?>? requestDiskPersistence;

  /// Creates a new [DataflowGraphPropertiesResponse].
  /// [mode] The mode of the dataflow graph.
  /// [nodeConnections] List of connections between nodes in the dataflow graph.
  /// [nodes] List of nodes in the dataflow graph.
  /// [provisioningState] The provisioning state of the dataflow graph.
  /// [requestDiskPersistence] Disk persistence mode.
  new({
    pulumi.Input<String?>? mode,
    required this.nodeConnections,
    required this.nodes,
    required this.provisioningState,
    this.requestDiskPersistence,
  }) : mode = mode ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'nodeConnections':
          pulumi.Input.mapInputValue<
            List<DataflowGraphNodeConnectionResponse>,
            List<Map<String, dynamic>>
          >(
            nodeConnections,
            (value) =>
                pulumi.Input.encodeList<
                  DataflowGraphNodeConnectionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodes': nodes,
      'provisioningState': provisioningState,
      'requestDiskPersistence': ?requestDiskPersistence,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      nodeConnections: pulumi.decodeInput(
        map['nodeConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          DataflowGraphNodeConnectionResponse.fromMap,
        ),
      ),
      nodes: pulumi.decodeInput(
        map['nodes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      requestDiskPersistence: pulumi.decodeOptionalInput(
        map['requestDiskPersistence'],
        pulumi.decodeString,
      ),
    );
  }
}
