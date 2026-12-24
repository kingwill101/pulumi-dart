// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_flow_definition_node_configuration_knowledge_base_guardrail_configuration.dart';
import 'agent_flow_definition_node_configuration_knowledge_base_inference_configuration.dart';

class const AgentFlowDefinitionNodeConfigurationKnowledgeBase({
  /// Configuration of a guardrail for prompt generation. See `definition.node.configuration.prompt.guardrail_configuration` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationKnowledgeBaseGuardrailConfiguration?
  >?
  guardrailConfiguration,

  /// Inference configurations for the prompt. See `definition.node.configuration.prompt.source_configuration.inline.inference_configuration` Block for details.
  final pulumi.Input<
    AgentFlowDefinitionNodeConfigurationKnowledgeBaseInferenceConfiguration?
  >?
  inferenceConfiguration,

  /// Unique identifier of the knowledge base to query.
  required final pulumi.Input<String> knowledgeBaseId,

  /// Unique identifier of the model or [inference profile](https://docs.aws.amazon.com/bedrock/latest/userguide/cross-region-inference.html) to run inference with.
  required final pulumi.Input<String> modelId,

  /// Maximum number of results to retrieve from the knowledge base. Valid values are between 1 and 100.
  final pulumi.Input<int?>? numberOfResults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'guardrailConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationKnowledgeBaseGuardrailConfiguration,
            Map<String, dynamic>
          >(guardrailConfiguration, (value) => value.toMap()),
      'inferenceConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentFlowDefinitionNodeConfigurationKnowledgeBaseInferenceConfiguration,
            Map<String, dynamic>
          >(inferenceConfiguration, (value) => value.toMap()),
      'knowledgeBaseId': knowledgeBaseId,
      'modelId': modelId,
      'numberOfResults': ?numberOfResults,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      guardrailConfiguration: pulumi.decodeOptionalObjectInput(
        map['guardrailConfiguration'],
        AgentFlowDefinitionNodeConfigurationKnowledgeBaseGuardrailConfiguration
            .fromMap,
      ),
      inferenceConfiguration: pulumi.decodeOptionalObjectInput(
        map['inferenceConfiguration'],
        AgentFlowDefinitionNodeConfigurationKnowledgeBaseInferenceConfiguration
            .fromMap,
      ),
      knowledgeBaseId: pulumi.decodeInput(
        map['knowledgeBaseId'],
        pulumi.decodeString,
      ),
      modelId: pulumi.decodeInput(map['modelId'], pulumi.decodeString),
      numberOfResults: pulumi.decodeOptionalInput(
        map['numberOfResults'],
        pulumi.decodeInt,
      ),
    );
  }
}
