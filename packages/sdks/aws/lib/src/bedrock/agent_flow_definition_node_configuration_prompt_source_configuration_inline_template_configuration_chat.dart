// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_prompt_source_configuration_inline_template_configuration_chat_input_variable.dart';
import 'agent_flow_definition_node_configuration_prompt_source_configuration_inline_template_configuration_chat_message.dart';
import 'agent_flow_definition_node_configuration_prompt_source_configuration_inline_template_configuration_chat_system.dart';
import 'agent_flow_definition_node_configuration_prompt_source_configuration_inline_template_configuration_chat_tool_configuration.dart';

class const AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChat({
  /// Variables in the prompt template. See `definition.node.configuration.prompt.source_configuration.inline.template_configuration.text.input_variable` Block for details.
  final pulumi.Input<
    List<
      AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatInputVariable
    >?
  >?
  inputVariables,

  /// Messages in the chat for the prompt. See `definition.node.configuration.prompt.source_configuration.inline.template_configuration.chat.message` Block for details.
  required final pulumi.Input<
    List<
      AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatMessage
    >
  >
  messages,

  /// System prompts that provide context to the model or describe how it should behave. See `definition.node.configuration.prompt.source_configuration.inline.template_configuration.chat.system` Block for details.
  final pulumi.Input<
    List<
      AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatSystem
    >?
  >?
  systems,

  /// Configuration information for the tools that the model can use when generating a response. See `definition.node.configuration.prompt.source_configuration.inline.template_configuration.chat.tool_configuration` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatToolConfiguration?
  >?
  toolConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatInputVariable
            >,
            List<Map<String, dynamic>>
          >(
            inputVariables,
            (value) =>
                pulumi.Input.encodeList<
                  AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatInputVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'messages':
          pulumi.Input.mapInputValue<
            List<
              AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatMessage
            >,
            List<Map<String, dynamic>>
          >(
            messages,
            (value) =>
                pulumi.Input.encodeList<
                  AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'systems':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatSystem
            >,
            List<Map<String, dynamic>>
          >(
            systems,
            (value) =>
                pulumi.Input.encodeList<
                  AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatSystem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'toolConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatToolConfiguration,
            Map<String, dynamic>
          >(toolConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputVariables: pulumi.decodeOptionalInput(
        map['inputVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatInputVariable
              .fromMap,
        ),
      ),
      messages: pulumi.decodeInput(
        map['messages'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatMessage
              .fromMap,
        ),
      ),
      systems: pulumi.decodeOptionalInput(
        map['systems'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatSystem
              .fromMap,
        ),
      ),
      toolConfiguration: pulumi.decodeOptionalObjectInput(
        map['toolConfiguration'],
        AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatToolConfiguration
            .fromMap,
      ),
    );
  }
}
