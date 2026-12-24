// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_staging_context_datasource_references_looker_explore_reference.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesLooker({
  /// Required. References to Looker explores.
  /// Structure is documented below.
  required final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesLookerExploreReference
    >
  >
  exploreReferences,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exploreReferences':
          pulumi.Input.mapInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesLookerExploreReference
            >,
            List<Map<String, dynamic>>
          >(
            exploreReferences,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesLookerExploreReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exploreReferences: pulumi.decodeInput(
        map['exploreReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentStagingContextDatasourceReferencesLookerExploreReference
              .fromMap,
        ),
      ),
    );
  }
}
