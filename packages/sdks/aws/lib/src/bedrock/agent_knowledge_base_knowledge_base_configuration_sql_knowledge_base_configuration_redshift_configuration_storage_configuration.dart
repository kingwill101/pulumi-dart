// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_sql_knowledge_base_configuration_redshift_configuration_storage_configuration_aws_data_catalog_configuration.dart';
import 'agent_knowledge_base_knowledge_base_configuration_sql_knowledge_base_configuration_redshift_configuration_storage_configuration_redshift_configuration.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfiguration({
  /// Configurations for storage in AWS Glue Data Catalog. See `awsDataCatalogConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfigurationAwsDataCatalogConfiguration?
  >?
  awsDataCatalogConfiguration,

  /// Configurations for storage in Amazon Redshift. See `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.storage_configuration.redshift_configuration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfigurationRedshiftConfiguration?
  >?
  redshiftConfiguration,

  /// Vector store service in which the knowledge base is stored. Valid Values: `MONGO_DB_ATLAS`, `OPENSEARCH_SERVERLESS`, `OPENSEARCH_MANAGED_CLUSTER`, `PINECONE`, `REDIS_ENTERPRISE_CLOUD`, `RDS`, `S3_VECTORS`, `NEPTUNE_ANALYTICS`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsDataCatalogConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfigurationAwsDataCatalogConfiguration,
            Map<String, dynamic>
          >(awsDataCatalogConfiguration, (value) => value.toMap()),
      'redshiftConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfigurationRedshiftConfiguration,
            Map<String, dynamic>
          >(redshiftConfiguration, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsDataCatalogConfiguration: pulumi.decodeOptionalObjectInput(
        map['awsDataCatalogConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfigurationAwsDataCatalogConfiguration
            .fromMap,
      ),
      redshiftConfiguration: pulumi.decodeOptionalObjectInput(
        map['redshiftConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfigurationRedshiftConfiguration
            .fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
