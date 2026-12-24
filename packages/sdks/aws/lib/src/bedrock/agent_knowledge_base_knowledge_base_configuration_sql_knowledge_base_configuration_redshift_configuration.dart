// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_sql_knowledge_base_configuration_redshift_configuration_query_engine_configuration.dart';
import 'agent_knowledge_base_knowledge_base_configuration_sql_knowledge_base_configuration_redshift_configuration_query_generation_configuration.dart';
import 'agent_knowledge_base_knowledge_base_configuration_sql_knowledge_base_configuration_redshift_configuration_storage_configuration.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfiguration({
  /// Configurations for an Amazon Redshift query engine. See `queryEngineConfiguration` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfiguration
  >
  queryEngineConfiguration,

  /// Configurations for generating queries. See `queryGenerationConfiguration` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfiguration?
  >?
  queryGenerationConfiguration,

  /// Configurations for Amazon Redshift database storage. See `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.storage_configuration` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfiguration
  >
  storageConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryEngineConfiguration':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfiguration,
            Map<String, dynamic>
          >(queryEngineConfiguration, (value) => value.toMap()),
      'queryGenerationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfiguration,
            Map<String, dynamic>
          >(queryGenerationConfiguration, (value) => value.toMap()),
      'storageConfiguration':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfiguration,
            Map<String, dynamic>
          >(storageConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryEngineConfiguration: pulumi.decodeObjectInput(
        map['queryEngineConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfiguration
            .fromMap,
      ),
      queryGenerationConfiguration: pulumi.decodeOptionalObjectInput(
        map['queryGenerationConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfiguration
            .fromMap,
      ),
      storageConfiguration: pulumi.decodeObjectInput(
        map['storageConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationStorageConfiguration
            .fromMap,
      ),
    );
  }
}
