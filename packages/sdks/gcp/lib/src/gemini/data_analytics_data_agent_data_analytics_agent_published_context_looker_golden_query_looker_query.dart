// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_analytics_data_agent_data_analytics_agent_published_context_looker_golden_query_looker_query_filter.dart';

class const DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextLookerGoldenQueryLookerQuery({
  /// Optional. The short alphanumeric identifier for the query, used for share links and Explore URLs.
  final pulumi.Input<String?>? clientId,

  /// Required. The LookML explore used to generate the query.
  required final pulumi.Input<String> explore,

  /// Optional. The fields to retrieve from the explore.
  final pulumi.Input<List<String>?>? fields,

  /// Optional. The filters to apply to the explore.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextLookerGoldenQueryLookerQueryFilter
    >?
  >?
  filters,

  /// Optional. Limit in the query.
  final pulumi.Input<String?>? limit,

  /// Required. The LookML model used to generate the query.
  required final pulumi.Input<String> model,

  /// Optional. The primary identifier for the query resource in Looker.
  final pulumi.Input<String?>? queryId,

  /// Optional. The sorts to apply to the explore.
  final pulumi.Input<List<String>?>? sorts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'explore': explore,
      'fields': ?fields,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextLookerGoldenQueryLookerQueryFilter
            >,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextLookerGoldenQueryLookerQueryFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'limit': ?limit,
      'model': model,
      'queryId': ?queryId,
      'sorts': ?sorts,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      explore: pulumi.decodeInput(map['explore'], pulumi.decodeString),
      fields: pulumi.decodeOptionalInput(
        map['fields'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          DataAnalyticsDataAgentDataAnalyticsAgentPublishedContextLookerGoldenQueryLookerQueryFilter
              .fromMap,
        ),
      ),
      limit: pulumi.decodeOptionalInput(map['limit'], pulumi.decodeString),
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      queryId: pulumi.decodeOptionalInput(map['queryId'], pulumi.decodeString),
      sorts: pulumi.decodeOptionalInput(
        map['sorts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
