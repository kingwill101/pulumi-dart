// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_storage_configuration_redis_enterprise_cloud_configuration_field_mapping.dart';

class const AgentKnowledgeBaseStorageConfigurationRedisEnterpriseCloudConfiguration({
  /// ARN of the secret that you created in AWS Secrets Manager that is linked to your Redis Enterprise Cloud database.
  required final pulumi.Input<String> credentialsSecretArn,

  /// Endpoint URL of the Redis Enterprise Cloud database.
  required final pulumi.Input<String> endpoint,

  /// Names of the fields to which to map information about the vector store. See `storage_configuration.redis_enterprise_cloud_configuration.field_mapping` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationRedisEnterpriseCloudConfigurationFieldMapping
  >
  fieldMapping,

  /// Name of the vector index.
  required final pulumi.Input<String> vectorIndexName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialsSecretArn': credentialsSecretArn,
      'endpoint': endpoint,
      'fieldMapping':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseStorageConfigurationRedisEnterpriseCloudConfigurationFieldMapping,
            Map<String, dynamic>
          >(fieldMapping, (value) => value.toMap()),
      'vectorIndexName': vectorIndexName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsSecretArn: pulumi.decodeInput(
        map['credentialsSecretArn'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      fieldMapping: pulumi.decodeObjectInput(
        map['fieldMapping'],
        AgentKnowledgeBaseStorageConfigurationRedisEnterpriseCloudConfigurationFieldMapping
            .fromMap,
      ),
      vectorIndexName: pulumi.decodeInput(
        map['vectorIndexName'],
        pulumi.decodeString,
      ),
    );
  }
}
