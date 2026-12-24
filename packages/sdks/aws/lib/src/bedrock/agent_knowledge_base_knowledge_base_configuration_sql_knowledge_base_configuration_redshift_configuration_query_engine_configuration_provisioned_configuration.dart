// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_sql_knowledge_base_configuration_redshift_configuration_query_engine_configuration_provisioned_configuration_auth_configuration.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfigurationProvisionedConfiguration({
  /// Configurations for authentication to Amazon Redshift. See `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_engine_configuration.provisioned_configuration.auth_configuration` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfigurationProvisionedConfigurationAuthConfiguration
  >
  authConfiguration,

  /// ID of the Amazon Redshift cluster.
  required final pulumi.Input<String> clusterIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfiguration':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfigurationProvisionedConfigurationAuthConfiguration,
            Map<String, dynamic>
          >(authConfiguration, (value) => value.toMap()),
      'clusterIdentifier': clusterIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfiguration: pulumi.decodeObjectInput(
        map['authConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfigurationProvisionedConfigurationAuthConfiguration
            .fromMap,
      ),
      clusterIdentifier: pulumi.decodeInput(
        map['clusterIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
