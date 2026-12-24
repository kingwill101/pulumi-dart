// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_last_published_context_datasource_references_bq.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferences({
  /// References to BigQuery tables.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferencesBq?
  >?
  bq,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bq':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferencesBq,
            Map<String, dynamic>
          >(bq, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bq: pulumi.decodeOptionalObjectInput(
        map['bq'],
        DataAnalyticsDataAgentDataAnalyticsAgentLastPublishedContextDatasourceReferencesBq
            .fromMap,
      ),
    );
  }
}
