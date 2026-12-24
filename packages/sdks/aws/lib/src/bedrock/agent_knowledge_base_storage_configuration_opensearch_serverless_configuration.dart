// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_storage_configuration_opensearch_serverless_configuration_field_mapping.dart';

class const AgentKnowledgeBaseStorageConfigurationOpensearchServerlessConfiguration({
  /// ARN of the OpenSearch Service vector store.
  required final pulumi.Input<String> collectionArn,

  /// Names of the fields to which to map information about the vector store. See `storage_configuration.opensearch_serverless_configuration.field_mapping` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationOpensearchServerlessConfigurationFieldMapping
  >
  fieldMapping,

  /// Name of the vector store.
  required final pulumi.Input<String> vectorIndexName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionArn': collectionArn,
      'fieldMapping':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseStorageConfigurationOpensearchServerlessConfigurationFieldMapping,
            Map<String, dynamic>
          >(fieldMapping, (value) => value.toMap()),
      'vectorIndexName': vectorIndexName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionArn: pulumi.decodeInput(
        map['collectionArn'],
        pulumi.decodeString,
      ),
      fieldMapping: pulumi.decodeObjectInput(
        map['fieldMapping'],
        AgentKnowledgeBaseStorageConfigurationOpensearchServerlessConfigurationFieldMapping
            .fromMap,
      ),
      vectorIndexName: pulumi.decodeInput(
        map['vectorIndexName'],
        pulumi.decodeString,
      ),
    );
  }
}
