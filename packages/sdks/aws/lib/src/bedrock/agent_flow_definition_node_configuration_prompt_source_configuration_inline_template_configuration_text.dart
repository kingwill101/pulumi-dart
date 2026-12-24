// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_prompt_source_configuration_inline_template_configuration_text_cache_point.dart';
import 'agent_flow_definition_node_configuration_prompt_source_configuration_inline_template_configuration_text_input_variable.dart';

class const AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationText({
  /// Cache checkpoint within a template configuration. See `definition.node.configuration.prompt.source_configuration.inline.template_configuration.text.cache_point` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationTextCachePoint?
  >?
  cachePoint,

  /// Variables in the prompt template. See `definition.node.configuration.prompt.source_configuration.inline.template_configuration.text.input_variable` Block for details.
  final pulumi.Input<
    List<
      AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationTextInputVariable
    >?
  >?
  inputVariables,

  /// Message for the prompt.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cachePoint':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationTextCachePoint,
            Map<String, dynamic>
          >(cachePoint, (value) => value.toMap()),
      'inputVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationTextInputVariable
            >,
            List<Map<String, dynamic>>
          >(
            inputVariables,
            (value) =>
                pulumi.Input.encodeList<
                  AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationTextInputVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cachePoint: pulumi.decodeOptionalObjectInput(
        map['cachePoint'],
        AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationTextCachePoint
            .fromMap,
      ),
      inputVariables: pulumi.decodeOptionalInput(
        map['inputVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineTemplateConfigurationTextInputVariable
              .fromMap,
        ),
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
