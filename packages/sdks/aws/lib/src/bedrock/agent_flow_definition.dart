// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_connection.dart';
import 'agent_flow_definition_node.dart';

class const AgentFlowDefinition({
  /// List of connection definitions in the flow. See `definition.connection` Block for details.
  final pulumi.Input<List<AgentFlowDefinitionConnection>?>? connections,

  /// List of node definitions in the flow. See `definition.node` Block for details.
  final pulumi.Input<List<AgentFlowDefinitionNode>?>? nodes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentFlowDefinitionConnection>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  AgentFlowDefinitionConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'nodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentFlowDefinitionNode>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<
                  AgentFlowDefinitionNode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentFlowDefinitionConnection.fromMap,
        ),
      ),
      nodes: pulumi.decodeOptionalInput(
        map['nodes'],
        (value) =>
            pulumi.decodeObjectList(value, AgentFlowDefinitionNode.fromMap),
      ),
    );
  }
}
