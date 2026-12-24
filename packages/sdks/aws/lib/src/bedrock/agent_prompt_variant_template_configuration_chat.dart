// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant_template_configuration_chat_input_variable.dart';
import 'agent_prompt_variant_template_configuration_chat_message.dart';
import 'agent_prompt_variant_template_configuration_chat_system.dart';
import 'agent_prompt_variant_template_configuration_chat_tool_configuration.dart';

class const AgentPromptVariantTemplateConfigurationChat({
  /// List of variables in the prompt template. See `inputVariable` Block for more information.
  final pulumi.Input<
    List<AgentPromptVariantTemplateConfigurationChatInputVariable>?
  >?
  inputVariables,

  /// List of messages in the chat for the prompt. See `message` Block for more information.
  required final pulumi.Input<
    List<AgentPromptVariantTemplateConfigurationChatMessage>
  >
  messages,

  /// List of system prompts to provide context to the model or to describe how it should behave. See `system` Block for more information.
  final pulumi.Input<List<AgentPromptVariantTemplateConfigurationChatSystem>?>?
  systems,

  /// Configuration information for the tools that the model can use when generating a response. See `toolConfiguration` Block for more information.
  final pulumi.Input<
    AgentPromptVariantTemplateConfigurationChatToolConfiguration?
  >?
  toolConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPromptVariantTemplateConfigurationChatInputVariable>,
            List<Map<String, dynamic>>
          >(
            inputVariables,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPromptVariantTemplateConfigurationChatInputVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'messages':
          pulumi.Input.mapInputValue<
            List<AgentPromptVariantTemplateConfigurationChatMessage>,
            List<Map<String, dynamic>>
          >(
            messages,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPromptVariantTemplateConfigurationChatMessage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'systems':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentPromptVariantTemplateConfigurationChatSystem>,
            List<Map<String, dynamic>>
          >(
            systems,
            (value) =>
                pulumi.Input.encodeList<
                  AgentPromptVariantTemplateConfigurationChatSystem,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'toolConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantTemplateConfigurationChatToolConfiguration,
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
          AgentPromptVariantTemplateConfigurationChatInputVariable.fromMap,
        ),
      ),
      messages: pulumi.decodeInput(
        map['messages'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPromptVariantTemplateConfigurationChatMessage.fromMap,
        ),
      ),
      systems: pulumi.decodeOptionalInput(
        map['systems'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentPromptVariantTemplateConfigurationChatSystem.fromMap,
        ),
      ),
      toolConfiguration: pulumi.decodeOptionalObjectInput(
        map['toolConfiguration'],
        AgentPromptVariantTemplateConfigurationChatToolConfiguration.fromMap,
      ),
    );
  }
}
