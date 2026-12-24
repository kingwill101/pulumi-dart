// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_prompt_source_configuration_inline.dart';
import 'agent_flow_definition_node_configuration_prompt_source_configuration_resource.dart';

class const AgentFlowDefinitionNodeConfigurationPromptSourceConfiguration({
  /// Configurations for a prompt that is defined inline. See `definition.node.configuration.prompt.source_configuration.inline` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInline?
  >?
  inline,

  /// Configurations for a prompt from Prompt management. See `definition.node.configuration.prompt.source_configuration.resource` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationResource?
  >?
  resource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inline':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInline,
            Map<String, dynamic>
          >(inline, (value) => value.toMap()),
      'resource':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationResource,
            Map<String, dynamic>
          >(resource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inline: pulumi.decodeOptionalObjectInput(
        map['inline'],
        AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInline
            .fromMap,
      ),
      resource: pulumi.decodeOptionalObjectInput(
        map['resource'],
        AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationResource
            .fromMap,
      ),
    );
  }
}
