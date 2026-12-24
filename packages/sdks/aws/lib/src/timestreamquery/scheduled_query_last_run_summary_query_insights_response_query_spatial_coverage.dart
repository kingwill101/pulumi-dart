// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_last_run_summary_query_insights_response_query_spatial_coverage_maxis.dart';

class const ScheduledQueryLastRunSummaryQueryInsightsResponseQuerySpatialCoverage({
  /// Insights into the most sub-optimal performing table on the temporal axis. See `recently_failed_runs.query_insights_response.query_temporal_range.max` Block for details.
  final pulumi.Input<
    List<
      ScheduledQueryLastRunSummaryQueryInsightsResponseQuerySpatialCoverageMaxis
    >?
  >?
  maxes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxes':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ScheduledQueryLastRunSummaryQueryInsightsResponseQuerySpatialCoverageMaxis
            >,
            List<Map<String, dynamic>>
          >(
            maxes,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryLastRunSummaryQueryInsightsResponseQuerySpatialCoverageMaxis,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxes: pulumi.decodeOptionalInput(
        map['maxes'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryLastRunSummaryQueryInsightsResponseQuerySpatialCoverageMaxis
              .fromMap,
        ),
      ),
    );
  }
}
