// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'timeline_aggregation_response.dart';
import 'timeline_error_response.dart';

/// Expansion result metadata.
class const TimelineResultsMetadataResponse({
  /// timeline aggregation per kind
  required final pulumi.Input<List<TimelineAggregationResponse>> aggregations,

  /// information about the failure queries
  final pulumi.Input<List<TimelineErrorResponse>?>? errors,

  /// the total items found for the timeline request
  required final pulumi.Input<int> totalCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregations':
          pulumi.Input.mapInputValue<
            List<TimelineAggregationResponse>,
            List<Map<String, dynamic>>
          >(
            aggregations,
            (value) =>
                pulumi.Input.encodeList<
                  TimelineAggregationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<TimelineErrorResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  TimelineErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'totalCount': totalCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregations: pulumi.decodeInput(
        map['aggregations'],
        (value) =>
            pulumi.decodeObjectList(value, TimelineAggregationResponse.fromMap),
      ),
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) =>
            pulumi.decodeObjectList(value, TimelineErrorResponse.fromMap),
      ),
      totalCount: pulumi.decodeInput(map['totalCount'], pulumi.decodeInt),
    );
  }
}
