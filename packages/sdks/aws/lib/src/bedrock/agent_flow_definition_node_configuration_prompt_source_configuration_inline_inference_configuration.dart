// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_prompt_source_configuration_inline_inference_configuration_text.dart';

class const AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineInferenceConfiguration({
  /// Message for the prompt.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineInferenceConfigurationText?
  >?
  text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'text':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineInferenceConfigurationText,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      text: pulumi.decodeOptionalObjectInput(
        map['text'],
        AgentFlowDefinitionNodeConfigurationPromptSourceConfigurationInlineInferenceConfigurationText
            .fromMap,
      ),
    );
  }
}
