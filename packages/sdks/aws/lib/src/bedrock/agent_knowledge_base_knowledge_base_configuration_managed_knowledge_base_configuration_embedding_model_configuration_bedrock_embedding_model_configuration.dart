// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_managed_knowledge_base_configuration_embedding_model_configuration_bedrock_embedding_model_configuration_audio.dart';
import 'agent_knowledge_base_knowledge_base_configuration_managed_knowledge_base_configuration_embedding_model_configuration_bedrock_embedding_model_configuration_video.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfiguration({
  /// Configuration for processing audio content in multimodal knowledge bases. See `audio` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfigurationAudio?
  >?
  audio,

  /// Dimension details for the vector configuration used on the Bedrock embeddings model.
  final pulumi.Input<int?>? dimensions,

  /// Data type for the vectors when using a model to convert text into vector embeddings. The model must support the specified data type for vector embeddings. Valid values are `FLOAT32` and `BINARY`.
  final pulumi.Input<String?>? embeddingDataType,

  /// Configuration for processing video content in multimodal knowledge bases. See `video` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfigurationVideo?
  >?
  video,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audio':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfigurationAudio,
            Map<String, dynamic>
          >(audio, (value) => value.toMap()),
      'dimensions': ?dimensions,
      'embeddingDataType': ?embeddingDataType,
      'video':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfigurationVideo,
            Map<String, dynamic>
          >(video, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audio: pulumi.decodeOptionalObjectInput(
        map['audio'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfigurationAudio
            .fromMap,
      ),
      dimensions: pulumi.decodeOptionalInput(
        map['dimensions'],
        pulumi.decodeInt,
      ),
      embeddingDataType: pulumi.decodeOptionalInput(
        map['embeddingDataType'],
        pulumi.decodeString,
      ),
      video: pulumi.decodeOptionalObjectInput(
        map['video'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfigurationBedrockEmbeddingModelConfigurationVideo
            .fromMap,
      ),
    );
  }
}
