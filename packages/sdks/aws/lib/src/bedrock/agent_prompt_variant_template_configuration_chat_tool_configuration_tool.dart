// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_prompt_variant_template_configuration_chat_tool_configuration_tool_cache_point.dart';
import 'agent_prompt_variant_template_configuration_chat_tool_configuration_tool_tool_spec.dart';

class const AgentPromptVariantTemplateConfigurationChatToolConfigurationTool({
  final pulumi.Input<
    AgentPromptVariantTemplateConfigurationChatToolConfigurationToolCachePoint?
  >?
  cachePoint,

  /// Specification for the tool. See `toolSpec` Block for more information.
  final pulumi.Input<
    AgentPromptVariantTemplateConfigurationChatToolConfigurationToolToolSpec?
  >?
  toolSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cachePoint':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantTemplateConfigurationChatToolConfigurationToolCachePoint,
            Map<String, dynamic>
          >(cachePoint, (value) => value.toMap()),
      'toolSpec':
          ?pulumi.Input.mapOptionalInputValue<
            AgentPromptVariantTemplateConfigurationChatToolConfigurationToolToolSpec,
            Map<String, dynamic>
          >(toolSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cachePoint: pulumi.decodeOptionalObjectInput(
        map['cachePoint'],
        AgentPromptVariantTemplateConfigurationChatToolConfigurationToolCachePoint
            .fromMap,
      ),
      toolSpec: pulumi.decodeOptionalObjectInput(
        map['toolSpec'],
        AgentPromptVariantTemplateConfigurationChatToolConfigurationToolToolSpec
            .fromMap,
      ),
    );
  }
}
