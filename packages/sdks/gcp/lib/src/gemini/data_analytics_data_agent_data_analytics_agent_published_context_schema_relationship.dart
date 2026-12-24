// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_published_context_schema_relationship_left_schema_paths.dart';
import 'data_analytics_data_agent_data_analytics_agent_published_context_schema_relationship_right_schema_paths.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationship({
  /// Optional. A confidence score for the suggested relationship.
  final pulumi.Input<double?>? confidenceScore,

  /// Required. An ordered list of fields for the left side of the join.
  /// Structure is documented below.
  required final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationshipLeftSchemaPaths
  >
  leftSchemaPaths,

  /// Required. An ordered list of fields for the right side of the join.
  /// Structure is documented below.
  required final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationshipRightSchemaPaths
  >
  rightSchemaPaths,

  /// Optional. Sources which generated the schema relation edge.
  /// Possible values: BIGQUERY_JOB_HISTORY, LLM_SUGGESTED, BIGQUERY_TABLE_CONSTRAINTS.
  final pulumi.Input<List<String>?>? sources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidenceScore': ?confidenceScore,
      'leftSchemaPaths':
          pulumi.Input.mapInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationshipLeftSchemaPaths,
            Map<String, dynamic>
          >(leftSchemaPaths, (value) => value.toMap()),
      'rightSchemaPaths':
          pulumi.Input.mapInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationshipRightSchemaPaths,
            Map<String, dynamic>
          >(rightSchemaPaths, (value) => value.toMap()),
      'sources': ?sources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidenceScore: pulumi.decodeOptionalInput(
        map['confidenceScore'],
        pulumi.decodeNumber,
      ),
      leftSchemaPaths: pulumi.decodeObjectInput(
        map['leftSchemaPaths'],
        DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationshipLeftSchemaPaths
            .fromMap,
      ),
      rightSchemaPaths: pulumi.decodeObjectInput(
        map['rightSchemaPaths'],
        DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextSchemaRelationshipRightSchemaPaths
            .fromMap,
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
