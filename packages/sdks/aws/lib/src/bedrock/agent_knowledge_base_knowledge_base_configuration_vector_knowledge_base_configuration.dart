// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_vector_knowledge_base_configuration_embedding_model_configuration.dart';
import 'agent_knowledge_base_knowledge_base_configuration_vector_knowledge_base_configuration_supplemental_data_storage_configuration.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfiguration({
  /// ARN of the model used to create vector embeddings for the knowledge base.
  required final pulumi.Input<String> embeddingModelArn,

  /// Embeddings model configuration details for the vector model used in the knowledge base. See `embeddingModelConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationEmbeddingModelConfiguration?
  >?
  embeddingModelConfiguration,

  /// Supplemental data storage configuration for images extracted from multimodal documents. See `supplementalDataStorageConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationSupplementalDataStorageConfiguration?
  >?
  supplementalDataStorageConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'embeddingModelArn': embeddingModelArn,
      'embeddingModelConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationEmbeddingModelConfiguration,
            Map<String, dynamic>
          >(embeddingModelConfiguration, (value) => value.toMap()),
      'supplementalDataStorageConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationSupplementalDataStorageConfiguration,
            Map<String, dynamic>
          >(supplementalDataStorageConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      embeddingModelArn: pulumi.decodeInput(
        map['embeddingModelArn'],
        pulumi.decodeString,
      ),
      embeddingModelConfiguration: pulumi.decodeOptionalObjectInput(
        map['embeddingModelConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationEmbeddingModelConfiguration
            .fromMap,
      ),
      supplementalDataStorageConfiguration: pulumi.decodeOptionalObjectInput(
        map['supplementalDataStorageConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationVectorKnowledgeBaseConfigurationSupplementalDataStorageConfiguration
            .fromMap,
      ),
    );
  }
}
