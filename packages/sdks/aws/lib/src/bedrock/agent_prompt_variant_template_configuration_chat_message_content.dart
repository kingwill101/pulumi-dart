// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant_template_configuration_chat_message_content_cache_point.dart';

class const AgentPromptVariantTemplateConfigurationChatMessageContent({
  /// Cache checkpoint within a message. See `cachePoint` Block for more information.
  final pulumi.Input<
    AgentPromptVariantTemplateConfigurationChatMessageContentCachePoint?
  >?
  cachePoint,

  /// Text in the message.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cachePoint':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantTemplateConfigurationChatMessageContentCachePoint,
            Map<String, dynamic>
          >(cachePoint, (value) => value.toMap()),
      'text': ?text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cachePoint: pulumi.decodeOptionalObjectInput(
        map['cachePoint'],
        AgentPromptVariantTemplateConfigurationChatMessageContentCachePoint
            .fromMap,
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
