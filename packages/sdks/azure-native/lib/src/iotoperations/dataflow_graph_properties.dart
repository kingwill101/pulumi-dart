import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_destination_node.dart';
import 'dataflow_graph_graph_node.dart';
import 'dataflow_graph_node_connection.dart';
import 'dataflow_graph_source_node.dart';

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

  /// Typed view of [nodes].
  pulumi.Output<List<DataflowGraphPropertiesNodesUnion>> get nodesValue =>
      nodes.toOutput().apply<List<DataflowGraphPropertiesNodesUnion>>(
        (items) => pulumi.decodeList<DataflowGraphPropertiesNodesUnion>(
          items,
          DataflowGraphPropertiesNodesUnion.fromValue,
        ),
      );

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

/// Typed variants selected by the 'nodeType' wire property.
sealed class DataflowGraphPropertiesNodesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataflowGraphPropertiesNodesUnion item => item,
    DataflowGraphDestinationNode item =>
      DataflowGraphPropertiesNodesUnionAsDataflowGraphDestinationNode(item),
    DataflowGraphGraphNode item =>
      DataflowGraphPropertiesNodesUnionAsDataflowGraphGraphNode(item),
    DataflowGraphSourceNode item =>
      DataflowGraphPropertiesNodesUnionAsDataflowGraphSourceNode(item),
    Map map => pulumi.decodeObject(
      map,
      DataflowGraphPropertiesNodesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataflowGraphPropertiesNodesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['nodeType']) {
    'Destination' =>
      DataflowGraphPropertiesNodesUnionAsDataflowGraphDestinationNode(
        DataflowGraphDestinationNode.fromMap(map),
      ),
    'Graph' => DataflowGraphPropertiesNodesUnionAsDataflowGraphGraphNode(
      DataflowGraphGraphNode.fromMap(map),
    ),
    'Source' => DataflowGraphPropertiesNodesUnionAsDataflowGraphSourceNode(
      DataflowGraphSourceNode.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DataflowGraphPropertiesNodesUnion discriminator',
    ),
  };
}

final class const DataflowGraphPropertiesNodesUnionAsDataflowGraphDestinationNode(
  final DataflowGraphDestinationNode value,
) extends DataflowGraphPropertiesNodesUnion {
  @override
  Map<String, dynamic> toMap() => {'nodeType': 'Destination', ...value.toMap()};
}

final class const DataflowGraphPropertiesNodesUnionAsDataflowGraphGraphNode(
  final DataflowGraphGraphNode value,
) extends DataflowGraphPropertiesNodesUnion {
  @override
  Map<String, dynamic> toMap() => {'nodeType': 'Graph', ...value.toMap()};
}

final class const DataflowGraphPropertiesNodesUnionAsDataflowGraphSourceNode(
  final DataflowGraphSourceNode value,
) extends DataflowGraphPropertiesNodesUnion {
  @override
  Map<String, dynamic> toMap() => {'nodeType': 'Source', ...value.toMap()};
}
