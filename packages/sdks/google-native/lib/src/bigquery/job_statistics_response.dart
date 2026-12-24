// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_masking_statistics_response.dart';
import 'job_statistics2_response.dart';
import 'job_statistics3_response.dart';
import 'job_statistics4_response.dart';
import 'job_statistics5_response.dart';
import 'job_statistics_reservation_usage_item_response.dart';
import 'row_level_security_statistics_response.dart';
import 'script_statistics_response.dart';
import 'session_info_response.dart';
import 'transaction_info_response.dart';

class const JobStatisticsResponse({
  /// [TrustedTester] [Output-only] Job progress (0.0 -&gt; 1.0) for LOAD and EXTRACT jobs.
  required final pulumi.Input<double> completionRatio,

  /// Statistics for a copy job.
  required final pulumi.Input<JobStatistics5Response> copy,

  /// Creation time of this job, in milliseconds since the epoch. This field will be present on all jobs.
  required final pulumi.Input<String> creationTime,

  /// Statistics for data masking. Present only for query and extract jobs.
  required final pulumi.Input<DataMaskingStatisticsResponse>
  dataMaskingStatistics,

  /// End time of this job, in milliseconds since the epoch. This field will be present whenever a job is in the DONE state.
  required final pulumi.Input<String> endTime,

  /// Statistics for an extract job.
  required final pulumi.Input<JobStatistics4Response> extract,

  /// Statistics for a load job.
  required final pulumi.Input<JobStatistics3Response> load,

  /// Number of child jobs executed.
  required final pulumi.Input<String> numChildJobs,

  /// If this is a child job, the id of the parent.
  required final pulumi.Input<String> parentJobId,

  /// Statistics for a query job.
  required final pulumi.Input<JobStatistics2Response> query,

  /// Quotas which delayed this job's start time.
  required final pulumi.Input<List<String>> quotaDeferments,

  /// Name of the primary reservation assigned to this job. Note that this could be different than reservations reported in the reservation usage field if parent reservations were used to execute this job.
  required final pulumi.Input<String> reservationId,

  /// Job resource usage breakdown by reservation.
  required final pulumi.Input<List<JobStatisticsReservationUsageItemResponse>>
  reservationUsage,

  /// [Preview] Statistics for row-level security. Present only for query and extract jobs.
  required final pulumi.Input<RowLevelSecurityStatisticsResponse>
  rowLevelSecurityStatistics,

  /// Statistics for a child job of a script.
  required final pulumi.Input<ScriptStatisticsResponse> scriptStatistics,

  /// [Preview] Information of the session if this job is part of one.
  required final pulumi.Input<SessionInfoResponse> sessionInfo,

  /// Start time of this job, in milliseconds since the epoch. This field will be present when the job transitions from the PENDING state to either RUNNING or DONE.
  required final pulumi.Input<String> startTime,

  /// [Deprecated] Use the bytes processed in the query statistics instead.
  required final pulumi.Input<String> totalBytesProcessed,

  /// Slot-milliseconds for the job.
  required final pulumi.Input<String> totalSlotMs,

  /// [Alpha] Information of the multi-statement transaction if this job is part of one.
  required final pulumi.Input<TransactionInfoResponse> transactionInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'completionRatio': completionRatio,
      'copy':
          pulumi.Input.mapInputValue<
            JobStatistics5Response,
            Map<String, dynamic>
          >(copy, (value) => value.toMap()),
      'creationTime': creationTime,
      'dataMaskingStatistics':
          pulumi.Input.mapInputValue<
            DataMaskingStatisticsResponse,
            Map<String, dynamic>
          >(dataMaskingStatistics, (value) => value.toMap()),
      'endTime': endTime,
      'extract':
          pulumi.Input.mapInputValue<
            JobStatistics4Response,
            Map<String, dynamic>
          >(extract, (value) => value.toMap()),
      'load':
          pulumi.Input.mapInputValue<
            JobStatistics3Response,
            Map<String, dynamic>
          >(load, (value) => value.toMap()),
      'numChildJobs': numChildJobs,
      'parentJobId': parentJobId,
      'query':
          pulumi.Input.mapInputValue<
            JobStatistics2Response,
            Map<String, dynamic>
          >(query, (value) => value.toMap()),
      'quotaDeferments': quotaDeferments,
      'reservationId': reservationId,
      'reservationUsage':
          pulumi.Input.mapInputValue<
            List<JobStatisticsReservationUsageItemResponse>,
            List<Map<String, dynamic>>
          >(
            reservationUsage,
            (value) =>
                pulumi.Input.encodeList<
                  JobStatisticsReservationUsageItemResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rowLevelSecurityStatistics':
          pulumi.Input.mapInputValue<
            RowLevelSecurityStatisticsResponse,
            Map<String, dynamic>
          >(rowLevelSecurityStatistics, (value) => value.toMap()),
      'scriptStatistics':
          pulumi.Input.mapInputValue<
            ScriptStatisticsResponse,
            Map<String, dynamic>
          >(scriptStatistics, (value) => value.toMap()),
      'sessionInfo':
          pulumi.Input.mapInputValue<SessionInfoResponse, Map<String, dynamic>>(
            sessionInfo,
            (value) => value.toMap(),
          ),
      'startTime': startTime,
      'totalBytesProcessed': totalBytesProcessed,
      'totalSlotMs': totalSlotMs,
      'transactionInfo':
          pulumi.Input.mapInputValue<
            TransactionInfoResponse,
            Map<String, dynamic>
          >(transactionInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      completionRatio: pulumi.decodeInput(
        map['completionRatio'],
        pulumi.decodeNumber,
      ),
      copy: pulumi.decodeObjectInput(
        map['copy'],
        JobStatistics5Response.fromMap,
      ),
      creationTime: pulumi.decodeInput(
        map['creationTime'],
        pulumi.decodeString,
      ),
      dataMaskingStatistics: pulumi.decodeObjectInput(
        map['dataMaskingStatistics'],
        DataMaskingStatisticsResponse.fromMap,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      extract: pulumi.decodeObjectInput(
        map['extract'],
        JobStatistics4Response.fromMap,
      ),
      load: pulumi.decodeObjectInput(
        map['load'],
        JobStatistics3Response.fromMap,
      ),
      numChildJobs: pulumi.decodeInput(
        map['numChildJobs'],
        pulumi.decodeString,
      ),
      parentJobId: pulumi.decodeInput(map['parentJobId'], pulumi.decodeString),
      query: pulumi.decodeObjectInput(
        map['query'],
        JobStatistics2Response.fromMap,
      ),
      quotaDeferments: pulumi.decodeInput(
        map['quotaDeferments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      reservationId: pulumi.decodeInput(
        map['reservationId'],
        pulumi.decodeString,
      ),
      reservationUsage: pulumi.decodeInput(
        map['reservationUsage'],
        (value) => pulumi.decodeObjectList(
          value,
          JobStatisticsReservationUsageItemResponse.fromMap,
        ),
      ),
      rowLevelSecurityStatistics: pulumi.decodeObjectInput(
        map['rowLevelSecurityStatistics'],
        RowLevelSecurityStatisticsResponse.fromMap,
      ),
      scriptStatistics: pulumi.decodeObjectInput(
        map['scriptStatistics'],
        ScriptStatisticsResponse.fromMap,
      ),
      sessionInfo: pulumi.decodeObjectInput(
        map['sessionInfo'],
        SessionInfoResponse.fromMap,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      totalBytesProcessed: pulumi.decodeInput(
        map['totalBytesProcessed'],
        pulumi.decodeString,
      ),
      totalSlotMs: pulumi.decodeInput(map['totalSlotMs'], pulumi.decodeString),
      transactionInfo: pulumi.decodeObjectInput(
        map['transactionInfo'],
        TransactionInfoResponse.fromMap,
      ),
    );
  }
}
