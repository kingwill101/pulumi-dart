// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_staging_context_schema_relationship_left_schema_paths.dart';
import 'data_analytics_data_agent_data_analytics_agent_staging_context_schema_relationship_right_schema_paths.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentStagingContextSchemaRelationship({
  /// Optional. A confidence score for the suggested relationship.
  final pulumi.Input<double?>? confidenceScore,

  /// Required. An ordered list of fields for the left side of the join.
  /// Structure is documented below.
  required final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentStagingContextSchemaRelationshipLeftSchemaPaths
  >
  leftSchemaPaths,

  /// Required. An ordered list of fields for the right side of the join.
  /// Structure is documented below.
  required final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentStagingContextSchemaRelationshipRightSchemaPaths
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
            DataAnalyticsDataAgentDataAnalyticsAgentStagingContextSchemaRelationshipLeftSchemaPaths,
            Map<String, dynamic>
          >(leftSchemaPaths, (value) => value.toMap()),
      'rightSchemaPaths':
          pulumi.Input.mapInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentStagingContextSchemaRelationshipRightSchemaPaths,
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
        DataAnalyticsDataAgentDataAnalyticsAgentStagingContextSchemaRelationshipLeftSchemaPaths
            .fromMap,
      ),
      rightSchemaPaths: pulumi.decodeObjectInput(
        map['rightSchemaPaths'],
        DataAnalyticsDataAgentDataAnalyticsAgentStagingContextSchemaRelationshipRightSchemaPaths
            .fromMap,
      ),
      sources: pulumi.decodeOptionalInput(
        map['sources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
