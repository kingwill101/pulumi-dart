// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_storage_configuration_opensearch_managed_cluster_configuration_field_mapping.dart';

class const AgentKnowledgeBaseStorageConfigurationOpensearchManagedClusterConfiguration({
  /// ARN of the OpenSearch domain.
  required final pulumi.Input<String> domainArn,

  /// Endpoint URL of the OpenSearch domain.
  required final pulumi.Input<String> domainEndpoint,

  /// Names of the fields to which to map information about the vector store. See `storage_configuration.opensearch_managed_cluster_configuration.field_mapping` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationOpensearchManagedClusterConfigurationFieldMapping
  >
  fieldMapping,

  /// Name of the vector store.
  required final pulumi.Input<String> vectorIndexName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domainArn': domainArn,
      'domainEndpoint': domainEndpoint,
      'fieldMapping':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseStorageConfigurationOpensearchManagedClusterConfigurationFieldMapping,
            Map<String, dynamic>
          >(fieldMapping, (value) => value.toMap()),
      'vectorIndexName': vectorIndexName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domainArn: pulumi.decodeInput(map['domainArn'], pulumi.decodeString),
      domainEndpoint: pulumi.decodeInput(
        map['domainEndpoint'],
        pulumi.decodeString,
      ),
      fieldMapping: pulumi.decodeObjectInput(
        map['fieldMapping'],
        AgentKnowledgeBaseStorageConfigurationOpensearchManagedClusterConfigurationFieldMapping
            .fromMap,
      ),
      vectorIndexName: pulumi.decodeInput(
        map['vectorIndexName'],
        pulumi.decodeString,
      ),
    );
  }
}
