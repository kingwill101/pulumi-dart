// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_prompt_source_configuration_inline_template_configuration_chat_tool_configuration_tool_choice_tool.dart';

class const AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatToolConfigurationToolChoice({
  /// Tools, at least one of which must be requested by the model. No text is generated but the results of tool use are sent back to the model to help generate a response. This block has no arguments.
  final pulumi.Input<Map<String, dynamic>?>? any,

  /// Tools. The model automatically decides whether to call a tool or to generate text instead. This block has no arguments.
  final pulumi.Input<Map<String, dynamic>?>? auto,

  /// Specific tool that the model must request. No text is generated but the results of tool use are sent back to the model to help generate a response. See `definition.node.configuration.prompt.source_configuration.inline.template_configuration.chat.tool_configuration.tool_choice.tool` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatToolConfigurationToolChoiceTool?
  >?
  tool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'any': ?any,
      'auto': ?auto,
      'tool':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatToolConfigurationToolChoiceTool,
            Map<String, dynamic>
          >(tool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      any: pulumi.decodeOptionalInput(
        map['any'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      auto: pulumi.decodeOptionalInput(
        map['auto'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      tool: pulumi.decodeOptionalObjectInput(
        map['tool'],
        AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationChatToolConfigurationToolChoiceTool
            .fromMap,
      ),
    );
  }
}
