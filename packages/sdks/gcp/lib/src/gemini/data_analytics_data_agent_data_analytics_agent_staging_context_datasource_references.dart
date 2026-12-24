// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_staging_context_datasource_references_bq.dart';
import 'data_analytics_data_agent_data_analytics_agent_staging_context_datasource_references_looker.dart';
import 'data_analytics_data_agent_data_analytics_agent_staging_context_datasource_references_studio.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferences({
  /// References to BigQuery tables.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBq?
  >?
  bq,

  /// References to Looker explores.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesLooker?
  >?
  looker,

  /// References to Looker Studio datasources.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesStudio?
  >?
  studio,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bq':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBq,
            Map<String, dynamic>
          >(bq, (value) => value.toMap()),
      'looker':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesLooker,
            Map<String, dynamic>
          >(looker, (value) => value.toMap()),
      'studio':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesStudio,
            Map<String, dynamic>
          >(studio, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bq: pulumi.decodeOptionalObjectInput(
        map['bq'],
        DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesBq
            .fromMap,
      ),
      looker: pulumi.decodeOptionalObjectInput(
        map['looker'],
        DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesLooker
            .fromMap,
      ),
      studio: pulumi.decodeOptionalObjectInput(
        map['studio'],
        DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesStudio
            .fromMap,
      ),
    );
  }
}
