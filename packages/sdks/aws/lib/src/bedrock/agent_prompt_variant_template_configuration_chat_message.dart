// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant_template_configuration_chat_message_content.dart';

class const AgentPromptVariantTemplateConfigurationChatMessage({
  /// Content for the message you pass to, or receive from, a model. See `content` Block for more information.
  final pulumi.Input<
    AgentPromptVariantTemplateConfigurationChatMessageContent?
  >?
  content,

  /// Role that the message belongs to.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantTemplateConfigurationChatMessageContent,
            Map<String, dynamic>
          >(content, (value) => value.toMap()),
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalObjectInput(
        map['content'],
        AgentPromptVariantTemplateConfigurationChatMessageContent.fromMap,
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
