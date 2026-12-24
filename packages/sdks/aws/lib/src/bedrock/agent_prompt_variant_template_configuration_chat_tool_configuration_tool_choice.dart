// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant_template_configuration_chat_tool_configuration_tool_choice_tool.dart';

class const AgentPromptVariantTemplateConfigurationChatToolConfigurationToolChoice({
  /// Tools, at least one of which must be requested by the model. No text is generated but the results of tool use are sent back to the model to help generate a response. This object has no fields.
  final pulumi.Input<Map<String, dynamic>?>? any,

  /// Tools from which the model automatically decides whether to call a tool or to generate text instead. This object has no fields.
  final pulumi.Input<Map<String, dynamic>?>? auto,

  /// Specific tool that the model must request. No text is generated but the results of tool use are sent back to the model to help generate a response. See `variant.template_configuration.chat.tool_configuration.tool_choice.tool` Block for more information.
  final pulumi.Input<
    AgentPromptVariantTemplateConfigurationChatToolConfigurationToolChoiceTool?
  >?
  tool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'any': ?any,
      'auto': ?auto,
      'tool':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantTemplateConfigurationChatToolConfigurationToolChoiceTool,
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
        AgentPromptVariantTemplateConfigurationChatToolConfigurationToolChoiceTool
            .fromMap,
      ),
    );
  }
}
