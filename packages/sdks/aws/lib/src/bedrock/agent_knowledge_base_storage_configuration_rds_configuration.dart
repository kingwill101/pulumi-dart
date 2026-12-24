// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_storage_configuration_rds_configuration_field_mapping.dart';

class const AgentKnowledgeBaseStorageConfigurationRdsConfiguration({
  /// ARN of the secret that you created in AWS Secrets Manager that is linked to your Amazon RDS database.
  required final pulumi.Input<String> credentialsSecretArn,

  /// Name of your Amazon RDS database.
  required final pulumi.Input<String> databaseName,

  /// Names of the fields to which to map information about the vector store. See `storage_configuration.rds_configuration.field_mapping` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationRdsConfigurationFieldMapping
  >
  fieldMapping,

  /// ARN of the vector store.
  required final pulumi.Input<String> resourceArn,

  /// Name of the table in the database.
  required final pulumi.Input<String> tableName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialsSecretArn': credentialsSecretArn,
      'databaseName': databaseName,
      'fieldMapping':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseStorageConfigurationRdsConfigurationFieldMapping,
            Map<String, dynamic>
          >(fieldMapping, (value) => value.toMap()),
      'resourceArn': resourceArn,
      'tableName': tableName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsSecretArn: pulumi.decodeInput(
        map['credentialsSecretArn'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      fieldMapping: pulumi.decodeObjectInput(
        map['fieldMapping'],
        AgentKnowledgeBaseStorageConfigurationRdsConfigurationFieldMapping
            .fromMap,
      ),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      tableName: pulumi.decodeInput(map['tableName'], pulumi.decodeString),
    );
  }
}
