// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_knowledge_base_knowledge_base_configuration_sql_knowledge_base_configuration_redshift_configuration_query_generation_configuration_generation_context_curated_query.dart';
import 'agent_knowledge_base_knowledge_base_configuration_sql_knowledge_base_configuration_redshift_configuration_query_generation_configuration_generation_context_table.dart';

class const AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContext({
  /// Information about example queries to help the query engine generate appropriate SQL queries. See `curatedQuery` Block for details.
  final pulumi.Input<
    List<
      AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContextCuratedQuery
    >?
  >?
  curatedQueries,

  /// Information about a table in the database. See `table` Block for details.
  final pulumi.Input<
    List<
      AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContextTable
    >?
  >?
  tables,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'curatedQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContextCuratedQuery
            >,
            List<Map<String, dynamic>>
          >(
            curatedQueries,
            (value) =>
                pulumi.Input.encodeList<
                  AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContextCuratedQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tables':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContextTable
            >,
            List<Map<String, dynamic>>
          >(
            tables,
            (value) =>
                pulumi.Input.encodeList<
                  AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContextTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      curatedQueries: pulumi.decodeOptionalInput(
        map['curatedQueries'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContextCuratedQuery
              .fromMap,
        ),
      ),
      tables: pulumi.decodeOptionalInput(
        map['tables'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentKnowledgeBaseKnowledgeBaseConfigurationSqlKnowledgeBaseConfigurationRedshiftConfigurationQueryGenerationConfigurationGenerationContextTable
              .fromMap,
        ),
      ),
    );
  }
}
