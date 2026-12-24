// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_sql_knowledge_base_configuration_redshift_configuration_query_engine_configuration_serverless_configuration_auth_configuration.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfigurationServerlessConfiguration({
  /// Configurations for authentication to Amazon Redshift Serverless. See `knowledge_base_configuration.sql_knowledge_base_configuration.redshift_configuration.query_engine_configuration.serverless_configuration.auth_configuration` Block for details.
  required final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfigurationServerlessConfigurationAuthConfiguration
  >
  authConfiguration,

  /// ARN of the Amazon Redshift workgroup.
  required final pulumi.Input<String> workgroupArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authConfiguration':
          pulumi.Input.mapInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfigurationServerlessConfigurationAuthConfiguration,
            Map<String, dynamic>
          >(authConfiguration, (value) => value.toMap()),
      'workgroupArn': workgroupArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authConfiguration: pulumi.decodeObjectInput(
        map['authConfiguration'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryEngineConfigurationServerlessConfigurationAuthConfiguration
            .fromMap,
      ),
      workgroupArn: pulumi.decodeInput(
        map['workgroupArn'],
        pulumi.decodeString,
      ),
    );
  }
}
