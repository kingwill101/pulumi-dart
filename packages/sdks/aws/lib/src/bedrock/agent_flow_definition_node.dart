// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration.dart';
import 'agent_flow_definition_node_input.dart';
import 'agent_flow_definition_node_output.dart';

class const AgentFlowDefinitionNode({
  /// Configurations for the node. See `definition.node.configuration` Block for details.
  final pulumi.Input<AgentFlowDefinitionNodeConfiguration?>? configuration,

  /// Configurations for an input flow node in your flow. The `definition.node.input` block can't be specified for this node. This block has no arguments.
  final pulumi.Input<List<AgentFlowDefinitionNodeInput>?>? inputs,

  /// Name for the flow.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> name,

  /// Configurations for an output flow node in your flow. The `definition.node.output` block can't be specified for this node. This block has no arguments.
  final pulumi.Input<List<AgentFlowDefinitionNodeOutput>?>? outputs,

  /// Data type of the output. If the output doesn't match this type at runtime, a validation error is thrown.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfiguration,
            Map<String, dynamic>
          >(configuration, (value) => value.toMap()),
      'inputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentFlowDefinitionNodeInput>,
            List<Map<String, dynamic>>
          >(
            inputs,
            (value) =>
                pulumi.Input.encodeList<
                  AgentFlowDefinitionNodeInput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'outputs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentFlowDefinitionNodeOutput>,
            List<Map<String, dynamic>>
          >(
            outputs,
            (value) =>
                pulumi.Input.encodeList<
                  AgentFlowDefinitionNodeOutput,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeOptionalObjectInput(
        map['configuration'],
        AgentFlowDefinitionNodeConfiguration.fromMap,
      ),
      inputs: pulumi.decodeOptionalInput(
        map['inputs'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentFlowDefinitionNodeInput.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      outputs: pulumi.decodeOptionalInput(
        map['outputs'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentFlowDefinitionNodeOutput.fromMap,
        ),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
