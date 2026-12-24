// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_prompt_guardrail_configuration.dart';
import 'agent_flow_definition_node_configuration_prompt_source_configuration.dart';

class const AgentFlowDefinitionNodeConfigurationPrompt({
  /// Configuration of a guardrail for prompt generation. See `definition.node.configuration.prompt.guardrail_configuration` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationPromptGuardrailConfiguration?
  >?
  guardrailConfiguration,

  /// Configuration of the prompt source, either inline or from Prompt management. See `definition.node.configuration.prompt.source_configuration` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationPromptSourceConfiguration?
  >?
  sourceConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guardrailConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationPromptGuardrailConfiguration,
            Map<String, dynamic>
          >(guardrailConfiguration, (value) => value.toMap()),
      'sourceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationPromptSourceConfiguration,
            Map<String, dynamic>
          >(sourceConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guardrailConfiguration: pulumi.decodeOptionalObjectInput(
        map['guardrailConfiguration'],
        AgentFlowDefinitionNodeConfigurationPromptGuardrailConfiguration
            .fromMap,
      ),
      sourceConfiguration: pulumi.decodeOptionalObjectInput(
        map['sourceConfiguration'],
        AgentFlowDefinitionNodeConfigurationPromptSourceConfiguration.fromMap,
      ),
    );
  }
}
