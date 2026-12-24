// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_storage_configuration_pinecone_configuration_field_mapping.dart';

class const AgentKnowledgeBaseStorageConfigurationPineconeConfiguration({
  /// Endpoint URL for your index management page.
  required final pulumi.Input<String> connectionString,

  /// ARN of the secret that you created in AWS Secrets Manager that is linked to your Pinecone API key.
  required final pulumi.Input<String> credentialsSecretArn,

  /// Names of the fields to which to map information about the vector store. See `storage_configuration.pinecone_configuration.field_mapping` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationPineconeConfigurationFieldMapping
  >
  fieldMapping,

  /// Namespace to be used to write new data to your database.
  final pulumi.Input<String?>? namespace,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionString': connectionString,
      'credentialsSecretArn': credentialsSecretArn,
      'fieldMapping':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseStorageConfigurationPineconeConfigurationFieldMapping,
            Map<String, dynamic>
          >(fieldMapping, (value) => value.toMap()),
      'namespace': ?namespace,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      credentialsSecretArn: pulumi.decodeInput(
        map['credentialsSecretArn'],
        pulumi.decodeString,
      ),
      fieldMapping: pulumi.decodeObjectInput(
        map['fieldMapping'],
        AgentKnowledgeBaseStorageConfigurationPineconeConfigurationFieldMapping
            .fromMap,
      ),
      namespace: pulumi.decodeOptionalInput(
        map['namespace'],
        pulumi.decodeString,
      ),
    );
  }
}
