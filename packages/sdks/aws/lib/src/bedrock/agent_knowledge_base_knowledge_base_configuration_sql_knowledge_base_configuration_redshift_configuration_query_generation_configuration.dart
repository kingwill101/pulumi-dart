// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_sql_knowledge_base_configuration_redshift_configuration_query_generation_configuration_generation_context.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfiguration({
  /// Time after which query generation will time out.
  final pulumi.Input<int?>? executionTimeoutSeconds,

  /// Configurations for context to use during query generation. See `generationContext` Block for details.
  final pulumi.Input<
    AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContext?
  >?
  generationContext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionTimeoutSeconds': ?executionTimeoutSeconds,
      'generationContext':
          ?pulumi.Input.mapOptionalInputValue<
            AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContext,
            Map<String, dynamic>
          >(generationContext, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionTimeoutSeconds: pulumi.decodeOptionalInput(
        map['executionTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      generationContext: pulumi.decodeOptionalObjectInput(
        map['generationContext'],
        AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContext
            .fromMap,
      ),
    );
  }
}
