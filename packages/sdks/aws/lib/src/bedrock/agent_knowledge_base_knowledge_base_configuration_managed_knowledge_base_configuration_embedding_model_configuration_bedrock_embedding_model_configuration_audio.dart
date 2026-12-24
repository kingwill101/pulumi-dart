// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_managed_knowledge_base_configuration_embedding_model_configuration_bedrock_embedding_model_configuration_audio_segmentation_configuration.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfigurationAudio({
  /// Configuration for segmenting audio content during processing. See `segmentationConfiguration` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfigurationAudioSegmentationConfiguration
  >
  segmentationConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'segmentationConfiguration':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfigurationAudioSegmentationConfiguration,
            Map<String, dynamic>
          >(segmentationConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      segmentationConfiguration: pulumi.decodeObjectInput(
        map['segmentationConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfigurationAudioSegmentationConfiguration
            .fromMap,
      ),
    );
  }
}
