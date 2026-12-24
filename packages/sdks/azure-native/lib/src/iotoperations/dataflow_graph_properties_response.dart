import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_graph_destination_node_response.dart';
import 'dataflow_graph_graph_node_response.dart';
import 'dataflow_graph_node_connection_response.dart';
import 'dataflow_graph_source_node_response.dart';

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

  /// Typed view of [nodes].
  pulumi.Output<List<DataflowGraphPropertiesResponseNodesUnion>>
  get nodesValue =>
      nodes.toOutput().apply<List<DataflowGraphPropertiesResponseNodesUnion>>(
        (items) => pulumi.decodeList<DataflowGraphPropertiesResponseNodesUnion>(
          items,
          DataflowGraphPropertiesResponseNodesUnion.fromValue,
        ),
      );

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

/// Typed variants selected by the 'nodeType' wire property.
sealed class DataflowGraphPropertiesResponseNodesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataflowGraphPropertiesResponseNodesUnion item => item,
    DataflowGraphDestinationNodeResponse item =>
      DataflowGraphPropertiesResponseNodesUnionAsDataflowGraphDestinationNodeResponse(
        item,
      ),
    DataflowGraphGraphNodeResponse item =>
      DataflowGraphPropertiesResponseNodesUnionAsDataflowGraphGraphNodeResponse(
        item,
      ),
    DataflowGraphSourceNodeResponse item =>
      DataflowGraphPropertiesResponseNodesUnionAsDataflowGraphSourceNodeResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DataflowGraphPropertiesResponseNodesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DataflowGraphPropertiesResponseNodesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['nodeType']) {
    'Destination' =>
      DataflowGraphPropertiesResponseNodesUnionAsDataflowGraphDestinationNodeResponse(
        DataflowGraphDestinationNodeResponse.fromMap(map),
      ),
    'Graph' =>
      DataflowGraphPropertiesResponseNodesUnionAsDataflowGraphGraphNodeResponse(
        DataflowGraphGraphNodeResponse.fromMap(map),
      ),
    'Source' =>
      DataflowGraphPropertiesResponseNodesUnionAsDataflowGraphSourceNodeResponse(
        DataflowGraphSourceNodeResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DataflowGraphPropertiesResponseNodesUnion discriminator',
    ),
  };
}

final class const DataflowGraphPropertiesResponseNodesUnionAsDataflowGraphDestinationNodeResponse(
  final DataflowGraphDestinationNodeResponse value,
) extends DataflowGraphPropertiesResponseNodesUnion {
  @override
  Map<String, dynamic> toMap() => {'nodeType': 'Destination', ...value.toMap()};
}

final class const DataflowGraphPropertiesResponseNodesUnionAsDataflowGraphGraphNodeResponse(
  final DataflowGraphGraphNodeResponse value,
) extends DataflowGraphPropertiesResponseNodesUnion {
  @override
  Map<String, dynamic> toMap() => {'nodeType': 'Graph', ...value.toMap()};
}

final class const DataflowGraphPropertiesResponseNodesUnionAsDataflowGraphSourceNodeResponse(
  final DataflowGraphSourceNodeResponse value,
) extends DataflowGraphPropertiesResponseNodesUnion {
  @override
  Map<String, dynamic> toMap() => {'nodeType': 'Source', ...value.toMap()};
}
