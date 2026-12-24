// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_last_published_context_datasource_references_bq_table_reference.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferencesBq({
  /// References to BigQuery tables.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferencesBqTableReference
    >?
  >?
  tableReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tableReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferencesBqTableReference
            >,
            List<Map<String, dynamic>>
          >(
            tableReferences,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferencesBqTableReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tableReferences: pulumi.decodeOptionalInput(
        map['tableReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferencesBqTableReference
              .fromMap,
        ),
      ),
    );
  }
}
