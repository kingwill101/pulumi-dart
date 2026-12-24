// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_managed_knowledge_base_configuration_embedding_model_configuration.dart';
import 'agent_knowledge_base_knowledge_base_configuration_managed_knowledge_base_configuration_server_side_encryption_configuration.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfiguration({
  /// ARN of the embedding model. Required when `embeddingModelType` is `CUSTOM`.
  final pulumi.Input<String?>? embeddingModelArn,

  /// Configuration for the embedding model. Required when `embeddingModelType` is `CUSTOM`. See `embeddingModelConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfiguration?
  >?
  embeddingModelConfiguration,

  /// Type of embedding model. Valid values: `MANAGED`, `CUSTOM`. When `MANAGED`, no model selection or configuration is required. When `CUSTOM`, `embeddingModelArn` and `embeddingModelConfiguration` are required. Defaults to `MANAGED`.
  final pulumi.Input<String?>? embeddingModelType,

  /// Server-side encryption configuration for the managed knowledge base. See `serverSideEncryptionConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationServerSideEncryptionConfiguration?
  >?
  serverSideEncryptionConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'embeddingModelArn': ?embeddingModelArn,
      'embeddingModelConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfiguration,
            Map<String, dynamic>
          >(embeddingModelConfiguration, (value) => value.toMap()),
      'embeddingModelType': ?embeddingModelType,
      'serverSideEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationServerSideEncryptionConfiguration,
            Map<String, dynamic>
          >(serverSideEncryptionConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      embeddingModelArn: pulumi.decodeOptionalInput(
        map['embeddingModelArn'],
        pulumi.decodeString,
      ),
      embeddingModelConfiguration: pulumi.decodeOptionalObjectInput(
        map['embeddingModelConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationEmbeddingModelConfiguration
            .fromMap,
      ),
      embeddingModelType: pulumi.decodeOptionalInput(
        map['embeddingModelType'],
        pulumi.decodeString,
      ),
      serverSideEncryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['serverSideEncryptionConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationManagedKnowledgeBaseConfigurationServerSideEncryptionConfiguration
            .fromMap,
      ),
    );
  }
}
