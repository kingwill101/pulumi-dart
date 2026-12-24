// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_staging_context_datasource_references.dart';
import 'data_analytics_data_agent_data_analytics_agent_staging_context_example_query.dart';
import 'data_analytics_data_agent_data_analytics_agent_staging_context_glossary_term.dart';
import 'data_analytics_data_agent_data_analytics_agent_staging_context_looker_golden_query.dart';
import 'data_analytics_data_agent_data_analytics_agent_staging_context_options.dart';
import 'data_analytics_data_agent_data_analytics_agent_staging_context_schema_relationship.dart';
import 'data_analytics_data_agent_data_analytics_agent_staging_context_user_functions.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentStagingContext({
  /// Required. Data sources that are available for answering questions.
  /// Structure is documented below.
  required final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferences
  >
  datasourceReferences,

  /// Optional. A list of example queries for BigQuery data sources.
  /// Structure is documented below.
  final pulumi.Input<
    List<DataAnalyticsDataAgentDataAnalyticsAgentStagingContextExampleQuery>?
  >?
  exampleQueries,

  /// Optional. Term definitions for the agent's domain.
  /// Structure is documented below.
  final pulumi.Input<
    List<DataAnalyticsDataAgentDataAnalyticsAgentStagingContextGlossaryTerm>?
  >?
  glossaryTerms,

  /// Optional. A list of golden queries for Looker data sources.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentStagingContextLookerGoldenQuery
    >?
  >?
  lookerGoldenQueries,

  /// Optional. Additional options for the conversation.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentStagingContextOptions?
  >?
  options,

  /// Optional. Relationships between table schemas, including referencing
  /// and referenced columns.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentStagingContextSchemaRelationship
    >?
  >?
  schemaRelationships,

  /// Optional. The basic entry point for data owners creating domain
  /// knowledge for the agent.
  final pulumi.Input<String?>? systemInstruction,

  /// Optional. A collection of user functions to be included in context.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentStagingContextUserFunctions?
  >?
  userFunctions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasourceReferences':
          pulumi.Input.mapInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferences,
            Map<String, dynamic>
          >(datasourceReferences, (value) => value.toMap()),
      'exampleQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentStagingContextExampleQuery
            >,
            List<Map<String, dynamic>>
          >(
            exampleQueries,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentStagingContextExampleQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'glossaryTerms':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentStagingContextGlossaryTerm
            >,
            List<Map<String, dynamic>>
          >(
            glossaryTerms,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentStagingContextGlossaryTerm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lookerGoldenQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentStagingContextLookerGoldenQuery
            >,
            List<Map<String, dynamic>>
          >(
            lookerGoldenQueries,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentStagingContextLookerGoldenQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentStagingContextOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'schemaRelationships':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentStagingContextSchemaRelationship
            >,
            List<Map<String, dynamic>>
          >(
            schemaRelationships,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentStagingContextSchemaRelationship,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'systemInstruction': ?systemInstruction,
      'userFunctions':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentStagingContextUserFunctions,
            Map<String, dynamic>
          >(userFunctions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasourceReferences: pulumi.decodeObjectInput(
        map['datasourceReferences'],
        DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferences
            .fromMap,
      ),
      exampleQueries: pulumi.decodeOptionalInput(
        map['exampleQueries'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentStagingContextExampleQuery
              .fromMap,
        ),
      ),
      glossaryTerms: pulumi.decodeOptionalInput(
        map['glossaryTerms'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentStagingContextGlossaryTerm
              .fromMap,
        ),
      ),
      lookerGoldenQueries: pulumi.decodeOptionalInput(
        map['lookerGoldenQueries'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentStagingContextLookerGoldenQuery
              .fromMap,
        ),
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        DataAnalyticsDataAgentDataAnalyticsAgentStagingContextOptions.fromMap,
      ),
      schemaRelationships: pulumi.decodeOptionalInput(
        map['schemaRelationships'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentStagingContextSchemaRelationship
              .fromMap,
        ),
      ),
      systemInstruction: pulumi.decodeOptionalInput(
        map['systemInstruction'],
        pulumi.decodeString,
      ),
      userFunctions: pulumi.decodeOptionalObjectInput(
        map['userFunctions'],
        DataAnalyticsDataAgentDataAnalyticsAgentStagingContextUserFunctions
            .fromMap,
      ),
    );
  }
}
