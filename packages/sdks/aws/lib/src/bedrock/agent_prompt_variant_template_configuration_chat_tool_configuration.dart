// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant_template_configuration_chat_tool_configuration_tool.dart';
import 'agent_prompt_variant_template_configuration_chat_tool_configuration_tool_choice.dart';

class const AgentPromptVariantTemplateConfigurationChatToolConfiguration({
  /// Configuration for which tools the model should request when invoked. See `toolChoice` Block for more information.
  final pulumi.Input<
    AgentPromptVariantTemplateConfigurationChatToolConfigurationToolChoice?
  >?
  toolChoice,

  /// List of tools to pass to a model. See `variant.template_configuration.chat.tool_configuration.tool` Block for more information.
  final pulumi.Input<
    List<AgentPromptVariantTemplateConfigurationChatToolConfigurationTool>?
  >?
  tools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'toolChoice':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantTemplateConfigurationChatToolConfigurationToolChoice,
            Map<String, dynamic>
          >(toolChoice, (value) => value.toMap()),
      'tools':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentPromptVariantTemplateConfigurationChatToolConfigurationTool
            >,
            List<Map<String, dynamic>>
          >(
            tools,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPromptVariantTemplateConfigurationChatToolConfigurationTool,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      toolChoice: pulumi.decodeOptionalObjectInput(
        map['toolChoice'],
        AgentPromptVariantTemplateConfigurationChatToolConfigurationToolChoice
            .fromMap,
      ),
      tools: pulumi.decodeOptionalInput(
        map['tools'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPromptVariantTemplateConfigurationChatToolConfigurationTool
              .fromMap,
        ),
      ),
    );
  }
}
