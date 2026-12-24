// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_staging_context_datasource_references_bq_property_graph_reference.dart';
import 'data_analytics_data_agent_data_analytics_agent_staging_context_datasource_references_bq_table_reference.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBq({
  /// Optional. References to BigQuery property graphs.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBqPropertyGraphReference
    >?
  >?
  propertyGraphReferences,

  /// References to BigQuery tables.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBqTableReference
    >?
  >?
  tableReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'propertyGraphReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBqPropertyGraphReference
            >,
            List<Map<String, dynamic>>
          >(
            propertyGraphReferences,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBqPropertyGraphReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tableReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBqTableReference
            >,
            List<Map<String, dynamic>>
          >(
            tableReferences,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBqTableReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      propertyGraphReferences: pulumi.decodeOptionalInput(
        map['propertyGraphReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBqPropertyGraphReference
              .fromMap,
        ),
      ),
      tableReferences: pulumi.decodeOptionalInput(
        map['tableReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBqTableReference
              .fromMap,
        ),
      ),
    );
  }
}
