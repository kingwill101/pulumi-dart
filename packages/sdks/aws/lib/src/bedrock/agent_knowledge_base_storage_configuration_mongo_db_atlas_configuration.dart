// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_storage_configuration_mongo_db_atlas_configuration_field_mapping.dart';

class const AgentKnowledgeBaseStorageConfigurationMongoDbAtlasConfiguration({
  /// Name of the collection in the MongoDB Atlas database.
  required final pulumi.Input<String> collectionName,

  /// ARN of the secret that you created in AWS Secrets Manager that is linked to your MongoDB Atlas database.
  required final pulumi.Input<String> credentialsSecretArn,

  /// Name of the database in the MongoDB Atlas database.
  required final pulumi.Input<String> databaseName,

  /// Endpoint URL of the MongoDB Atlas database.
  required final pulumi.Input<String> endpoint,

  /// Name of the VPC endpoint service in your account that is connected to your MongoDB Atlas cluster.
  final pulumi.Input<String?>? endpointServiceName,

  /// Names of the fields to which to map information about the vector store. See `storage_configuration.mongo_db_atlas_configuration.field_mapping` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseStorageConfigurationMongoDbAtlasConfigurationFieldMapping
  >
  fieldMapping,

  /// Name of the text search index in the MongoDB collection. Required for hybrid search.
  final pulumi.Input<String?>? textIndexName,

  /// Name of the vector index.
  required final pulumi.Input<String> vectorIndexName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionName': collectionName,
      'credentialsSecretArn': credentialsSecretArn,
      'databaseName': databaseName,
      'endpoint': endpoint,
      'endpointServiceName': ?endpointServiceName,
      'fieldMapping':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseStorageConfigurationMongoDbAtlasConfigurationFieldMapping,
            Map<String, dynamic>
          >(fieldMapping, (value) => value.toMap()),
      'textIndexName': ?textIndexName,
      'vectorIndexName': vectorIndexName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionName: pulumi.decodeInput(
        map['collectionName'],
        pulumi.decodeString,
      ),
      credentialsSecretArn: pulumi.decodeInput(
        map['credentialsSecretArn'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      endpointServiceName: pulumi.decodeOptionalInput(
        map['endpointServiceName'],
        pulumi.decodeString,
      ),
      fieldMapping: pulumi.decodeObjectInput(
        map['fieldMapping'],
        AgentKnowledgeBaseStorageConfigurationMongoDbAtlasConfigurationFieldMapping
            .fromMap,
      ),
      textIndexName: pulumi.decodeOptionalInput(
        map['textIndexName'],
        pulumi.decodeString,
      ),
      vectorIndexName: pulumi.decodeInput(
        map['vectorIndexName'],
        pulumi.decodeString,
      ),
    );
  }
}
