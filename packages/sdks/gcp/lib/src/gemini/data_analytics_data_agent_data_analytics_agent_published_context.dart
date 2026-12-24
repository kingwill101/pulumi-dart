// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_published_context_datasource_references.dart';
import 'data_analytics_data_agent_data_analytics_agent_published_context_example_query.dart';
import 'data_analytics_data_agent_data_analytics_agent_published_context_glossary_term.dart';
import 'data_analytics_data_agent_data_analytics_agent_published_context_looker_golden_query.dart';
import 'data_analytics_data_agent_data_analytics_agent_published_context_options.dart';
import 'data_analytics_data_agent_data_analytics_agent_published_context_schema_relationship.dart';
import 'data_analytics_data_agent_data_analytics_agent_published_context_user_functions.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContext({
  /// Required. Data sources that are available for answering questions.
  /// Structure is documented below.
  required final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferences
  >
  datasourceReferences,

  /// Optional. A list of example queries for BigQuery data sources.
  /// Structure is documented below.
  final pulumi.Input<
    List<DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextExampleQuery>?
  >?
  exampleQueries,

  /// Optional. Term definitions for the agent's domain.
  /// Structure is documented below.
  final pulumi.Input<
    List<DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextGlossaryTerm>?
  >?
  glossaryTerms,

  /// Optional. A list of golden queries for Looker data sources.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextLookerGoldenQuery
    >?
  >?
  lookerGoldenQueries,

  /// Optional. Additional options for the conversation.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextOptions?
  >?
  options,

  /// Optional. Relationships between table schemas, including referencing
  /// and referenced columns.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationship
    >?
  >?
  schemaRelationships,

  /// Optional. The basic entry point for data owners creating domain
  /// knowledge for the agent.
  final pulumi.Input<String?>? systemInstruction,

  /// Optional. A collection of user functions to be included in context.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextUserFunctions?
  >?
  userFunctions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasourceReferences':
          pulumi.Input.mapInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferences,
            Map<String, dynamic>
          >(datasourceReferences, (value) => value.toMap()),
      'exampleQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextExampleQuery
            >,
            List<Map<String, dynamic>>
          >(
            exampleQueries,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextExampleQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'glossaryTerms':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextGlossaryTerm
            >,
            List<Map<String, dynamic>>
          >(
            glossaryTerms,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextGlossaryTerm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lookerGoldenQueries':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextLookerGoldenQuery
            >,
            List<Map<String, dynamic>>
          >(
            lookerGoldenQueries,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextLookerGoldenQuery,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'schemaRelationships':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationship
            >,
            List<Map<String, dynamic>>
          >(
            schemaRelationships,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationship,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'systemInstruction': ?systemInstruction,
      'userFunctions':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextUserFunctions,
            Map<String, dynamic>
          >(userFunctions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasourceReferences: pulumi.decodeObjectInput(
        map['datasourceReferences'],
        DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferences
            .fromMap,
      ),
      exampleQueries: pulumi.decodeOptionalInput(
        map['exampleQueries'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextExampleQuery
              .fromMap,
        ),
      ),
      glossaryTerms: pulumi.decodeOptionalInput(
        map['glossaryTerms'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextGlossaryTerm
              .fromMap,
        ),
      ),
      lookerGoldenQueries: pulumi.decodeOptionalInput(
        map['lookerGoldenQueries'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextLookerGoldenQuery
              .fromMap,
        ),
      ),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextOptions.fromMap,
      ),
      schemaRelationships: pulumi.decodeOptionalInput(
        map['schemaRelationships'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationship
              .fromMap,
        ),
      ),
      systemInstruction: pulumi.decodeOptionalInput(
        map['systemInstruction'],
        pulumi.decodeString,
      ),
      userFunctions: pulumi.decodeOptionalObjectInput(
        map['userFunctions'],
        DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextUserFunctions
            .fromMap,
      ),
    );
  }
}
