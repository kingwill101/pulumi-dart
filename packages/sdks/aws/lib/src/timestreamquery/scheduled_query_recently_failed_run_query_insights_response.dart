// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_recently_failed_run_query_insights_response_query_spatial_coverage.dart';
import 'scheduled_query_recently_failed_run_query_insights_response_query_temporal_range.dart';

class const ScheduledQueryRecentlyFailedRunQueryInsightsResponse({
  /// Size of query result set in bytes. You can use this data to validate if the result set has changed as part of the query tuning exercise.
  final pulumi.Input<int?>? outputBytes,

  /// Total number of rows returned as part of the query result set. You can use this data to validate if the number of rows in the result set have changed as part of the query tuning exercise.
  final pulumi.Input<int?>? outputRows,

  /// Insights into the spatial coverage of the query, including the table with sub-optimal (max) spatial pruning. This information can help you identify areas for improvement in your partitioning strategy to enhance spatial pruning. See `recently_failed_runs.query_insights_response.query_spatial_coverage` Block for details.
  final pulumi.Input<
    List<
      ScheduledQueryRecentlyFailedRunQueryInsightsResponseQuerySpatialCoverage
    >?
  >?
  querySpatialCoverages,

  /// Number of tables in the query.
  final pulumi.Input<int?>? queryTableCount,

  /// Insights into the temporal range of the query, including the table with the largest (max) time range. Following are some of the potential options for optimizing time-based pruning: add missing time-predicates, remove functions around the time predicates, add time predicates to all the sub-queries. See `recently_failed_runs.query_insights_response.query_temporal_range` Block for details.
  final pulumi.Input<
    List<
      ScheduledQueryRecentlyFailedRunQueryInsightsResponseQueryTemporalRange
    >?
  >?
  queryTemporalRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outputBytes': ?outputBytes,
      'outputRows': ?outputRows,
      'querySpatialCoverages':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ScheduledQueryRecentlyFailedRunQueryInsightsResponseQuerySpatialCoverage
            >,
            List<Map<String, dynamic>>
          >(
            querySpatialCoverages,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryRecentlyFailedRunQueryInsightsResponseQuerySpatialCoverage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryTableCount': ?queryTableCount,
      'queryTemporalRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ScheduledQueryRecentlyFailedRunQueryInsightsResponseQueryTemporalRange
            >,
            List<Map<String, dynamic>>
          >(
            queryTemporalRanges,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryRecentlyFailedRunQueryInsightsResponseQueryTemporalRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outputBytes: pulumi.decodeOptionalInput(
        map['outputBytes'],
        pulumi.decodeInt,
      ),
      outputRows: pulumi.decodeOptionalInput(
        map['outputRows'],
        pulumi.decodeInt,
      ),
      querySpatialCoverages: pulumi.decodeOptionalInput(
        map['querySpatialCoverages'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryRecentlyFailedRunQueryInsightsResponseQuerySpatialCoverage
              .fromMap,
        ),
      ),
      queryTableCount: pulumi.decodeOptionalInput(
        map['queryTableCount'],
        pulumi.decodeInt,
      ),
      queryTemporalRanges: pulumi.decodeOptionalInput(
        map['queryTemporalRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryRecentlyFailedRunQueryInsightsResponseQueryTemporalRange
              .fromMap,
        ),
      ),
    );
  }
}
