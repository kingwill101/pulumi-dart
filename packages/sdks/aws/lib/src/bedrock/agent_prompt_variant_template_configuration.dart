// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant_template_configuration_chat.dart';
import 'agent_prompt_variant_template_configuration_text.dart';

class const AgentPromptVariantTemplateConfiguration({
  /// Configurations to use the prompt in a conversational format. See `chat` Block for more information.
  final pulumi.Input<AgentPromptVariantTemplateConfigurationChat?>? chat,

  /// Configurations for the text in a message for a prompt. See `variant.template_configuration.text` Block for more information.
  final pulumi.Input<AgentPromptVariantTemplateConfigurationText?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chat':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantTemplateConfigurationChat,
            Map<String, dynamic>
          >(chat, (value) => value.toMap()),
      'text':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantTemplateConfigurationText,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chat: pulumi.decodeOptionalObjectInput(
        map['chat'],
        AgentPromptVariantTemplateConfigurationChat.fromMap,
      ),
      text: pulumi.decodeOptionalObjectInput(
        map['text'],
        AgentPromptVariantTemplateConfigurationText.fromMap,
      ),
    );
  }
}
