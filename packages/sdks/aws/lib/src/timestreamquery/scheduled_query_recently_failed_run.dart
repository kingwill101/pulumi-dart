// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_recently_failed_run_error_report_location.dart';
import 'scheduled_query_recently_failed_run_execution_stat.dart';
import 'scheduled_query_recently_failed_run_query_insights_response.dart';

class const ScheduledQueryRecentlyFailedRun({
  /// S3 location for error report. See `recently_failed_runs.error_report_location` Block for details.
  final pulumi.Input<List<ScheduledQueryRecentlyFailedRunErrorReportLocation>?>?
  errorReportLocations,

  /// Statistics for a single scheduled query run. See `recently_failed_runs.execution_stats` Block for details.
  final pulumi.Input<List<ScheduledQueryRecentlyFailedRunExecutionStat>?>?
  executionStats,

  /// Error message for the scheduled query in case of failure. You might have to look at the error report to get more detailed error reasons.
  final pulumi.Input<String?>? failureReason,

  /// InvocationTime for this run. This is the time at which the query is scheduled to run. Parameter `@scheduled_runtime` can be used in the query to get the value.
  final pulumi.Input<String?>? invocationTime,

  /// Various insights and metrics related to the run summary of the scheduled query. See `recently_failed_runs.query_insights_response` Block for details.
  final pulumi.Input<
    List<ScheduledQueryRecentlyFailedRunQueryInsightsResponse>?
  >?
  queryInsightsResponses,

  /// Status of a scheduled query run. Valid values: `AUTO_TRIGGER_SUCCESS`, `AUTO_TRIGGER_FAILURE`, `MANUAL_TRIGGER_SUCCESS`, `MANUAL_TRIGGER_FAILURE`.
  final pulumi.Input<String?>? runStatus,

  /// Actual time when the query was run.
  final pulumi.Input<String?>? triggerTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorReportLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScheduledQueryRecentlyFailedRunErrorReportLocation>,
            List<Map<String, dynamic>>
          >(
            errorReportLocations,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryRecentlyFailedRunErrorReportLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executionStats':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScheduledQueryRecentlyFailedRunExecutionStat>,
            List<Map<String, dynamic>>
          >(
            executionStats,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryRecentlyFailedRunExecutionStat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failureReason': ?failureReason,
      'invocationTime': ?invocationTime,
      'queryInsightsResponses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScheduledQueryRecentlyFailedRunQueryInsightsResponse>,
            List<Map<String, dynamic>>
          >(
            queryInsightsResponses,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryRecentlyFailedRunQueryInsightsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runStatus': ?runStatus,
      'triggerTime': ?triggerTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorReportLocations: pulumi.decodeOptionalInput(
        map['errorReportLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryRecentlyFailedRunErrorReportLocation.fromMap,
        ),
      ),
      executionStats: pulumi.decodeOptionalInput(
        map['executionStats'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryRecentlyFailedRunExecutionStat.fromMap,
        ),
      ),
      failureReason: pulumi.decodeOptionalInput(
        map['failureReason'],
        pulumi.decodeString,
      ),
      invocationTime: pulumi.decodeOptionalInput(
        map['invocationTime'],
        pulumi.decodeString,
      ),
      queryInsightsResponses: pulumi.decodeOptionalInput(
        map['queryInsightsResponses'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryRecentlyFailedRunQueryInsightsResponse.fromMap,
        ),
      ),
      runStatus: pulumi.decodeOptionalInput(
        map['runStatus'],
        pulumi.decodeString,
      ),
      triggerTime: pulumi.decodeOptionalInput(
        map['triggerTime'],
        pulumi.decodeString,
      ),
    );
  }
}
