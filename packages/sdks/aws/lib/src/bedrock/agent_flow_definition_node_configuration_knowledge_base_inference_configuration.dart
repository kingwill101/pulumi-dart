// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_knowledge_base_inference_configuration_text.dart';

class const AgentFlowDefinitionNodeConfigurationKnowledgeBaseInferenceConfiguration({
  /// Message for the prompt.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationKnowledgeBaseInferenceConfigurationText?
  >?
  text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'text':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationKnowledgeBaseInferenceConfigurationText,
            Map<String, dynamic>
          >(text, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      text: pulumi.decodeOptionalObjectInput(
        map['text'],
        AgentFlowDefinitionNodeConfigurationKnowledgeBaseInferenceConfigurationText
            .fromMap,
      ),
    );
  }
}
