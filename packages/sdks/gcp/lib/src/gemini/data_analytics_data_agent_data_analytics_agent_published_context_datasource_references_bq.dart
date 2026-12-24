// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_published_context_datasource_references_bq_property_graph_reference.dart';
import 'data_analytics_data_agent_data_analytics_agent_published_context_datasource_references_bq_table_reference.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBq({
  /// Optional. References to BigQuery property graphs.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqPropertyGraphReference
    >?
  >?
  propertyGraphReferences,

  /// References to BigQuery tables.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReference
    >?
  >?
  tableReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'propertyGraphReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqPropertyGraphReference
            >,
            List<Map<String, dynamic>>
          >(
            propertyGraphReferences,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqPropertyGraphReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tableReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReference
            >,
            List<Map<String, dynamic>>
          >(
            tableReferences,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReference,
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
          DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqPropertyGraphReference
              .fromMap,
        ),
      ),
      tableReferences: pulumi.decodeOptionalInput(
        map['tableReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesBqTableReference
              .fromMap,
        ),
      ),
    );
  }
}
