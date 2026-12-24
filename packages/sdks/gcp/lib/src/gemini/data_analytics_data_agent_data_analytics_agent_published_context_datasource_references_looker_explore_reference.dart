// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_published_context_datasource_references_looker_explore_reference_private_looker_instance_info.dart';
import 'data_analytics_data_agent_data_analytics_agent_published_context_datasource_references_looker_explore_reference_schema.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesLookerExploreReference({
  /// Required. Name of the LookML Explore.
  required final pulumi.Input<String> explore,

  /// Optional. The base URL of the Looker instance.
  final pulumi.Input<String?>? lookerInstanceUri,

  /// Required. Name of the LookML model.
  required final pulumi.Input<String> lookmlModel,

  /// Optional. Private Looker instance info if the Looker instance is behind a private network.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesLookerExploreReferencePrivateLookerInstanceInfo?
  >?
  privateLookerInstanceInfo,

  /// Optional. The schema of the datasource.
  /// Structure is documented below.
  final pulumi.Input<
    DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesLookerExploreReferenceSchema?
  >?
  schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'explore': explore,
      'lookerInstanceUri': ?lookerInstanceUri,
      'lookmlModel': lookmlModel,
      'privateLookerInstanceInfo':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesLookerExploreReferencePrivateLookerInstanceInfo,
            Map<String, dynamic>
          >(privateLookerInstanceInfo, (value) => value.toMap()),
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesLookerExploreReferenceSchema,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      explore: pulumi.decodeInput(map['explore'], pulumi.decodeString),
      lookerInstanceUri: pulumi.decodeOptionalInput(
        map['lookerInstanceUri'],
        pulumi.decodeString,
      ),
      lookmlModel: pulumi.decodeInput(map['lookmlModel'], pulumi.decodeString),
      privateLookerInstanceInfo: pulumi.decodeOptionalObjectInput(
        map['privateLookerInstanceInfo'],
        DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesLookerExploreReferencePrivateLookerInstanceInfo
            .fromMap,
      ),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextDatasourceReferencesLookerExploreReferenceSchema
            .fromMap,
      ),
    );
  }
}
