// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_node_connection.dart';

/// DataflowGraph properties.
class DataflowGraphProperties {
  /// The mode of the dataflow graph.
  final pulumi.Input<dynamic>? mode;

  /// List of connections between nodes in the dataflow graph.
  final pulumi.Input<List<DataflowGraphNodeConnection>> nodeConnections;

  /// List of nodes in the dataflow graph.
  final pulumi.Input<List<dynamic>> nodes;

  /// Disk persistence mode.
  final pulumi.Input<dynamic>? requestDiskPersistence;

  /// Creates a new [DataflowGraphProperties].
  /// [mode] The mode of the dataflow graph.
  /// [nodeConnections] List of connections between nodes in the dataflow graph.
  /// [nodes] List of nodes in the dataflow graph.
  /// [requestDiskPersistence] Disk persistence mode.
  new({
    pulumi.Input<dynamic>? mode,
    required this.nodeConnections,
    required this.nodes,
    this.requestDiskPersistence,
  }) : mode = mode ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'nodeConnections':
          pulumi.Input.mapInputValue<
            List<DataflowGraphNodeConnection>,
            List<Map<String, dynamic>>
          >(
            nodeConnections,
            (value) =>
                pulumi.Input.encodeList<
                  DataflowGraphNodeConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodes': nodes,
      'requestDiskPersistence': ?requestDiskPersistence,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      nodeConnections: pulumi.decodeInput(
        map['nodeConnections'],
        (value) =>
            pulumi.decodeObjectList(value, DataflowGraphNodeConnection.fromMap),
      ),
      nodes: pulumi.decodeInput(
        map['nodes'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      requestDiskPersistence: pulumi.decodeOptionalInput(
        map['requestDiskPersistence'],
        (value) => value,
      ),
    );
  }
}
