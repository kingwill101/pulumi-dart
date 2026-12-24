// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entity_insight_item_response.dart';
import 'get_insights_results_metadata_response.dart';

/// Result data returned by getEntityInsights.
class const GetEntityInsightsResult({
  /// The metadata from the get insights operation results.
  final GetInsightsResultsMetadataResponse? metaData,

  /// The insights result values.
  final List<EntityInsightItemResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metaData': ?metaData?.toMap(),
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EntityInsightItemResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metaData: pulumi.decodeNullableObject(
        map['metaData'],
        GetInsightsResultsMetadataResponse.fromMap,
      ),
      value: pulumi.decodeOptional(
        map['value'],
        (value) =>
            pulumi.decodeObjectList(value, EntityInsightItemResponse.fromMap),
      ),
    );
  }
}
