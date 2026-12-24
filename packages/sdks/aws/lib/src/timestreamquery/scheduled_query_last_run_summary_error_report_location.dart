// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scheduled_query_last_run_summary_error_report_location_s3_report_location.dart';

class const ScheduledQueryLastRunSummaryErrorReportLocation({
  /// S3 location where error reports are written. See `recently_failed_runs.error_report_location.s3_report_location` Block for details.
  final pulumi.Input<
    List<ScheduledQueryLastRunSummaryErrorReportLocationS3ReportLocation>?
  >?
  s3ReportLocations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3ReportLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ScheduledQueryLastRunSummaryErrorReportLocationS3ReportLocation
            >,
            List<Map<String, dynamic>>
          >(
            s3ReportLocations,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduledQueryLastRunSummaryErrorReportLocationS3ReportLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3ReportLocations: pulumi.decodeOptionalInput(
        map['s3ReportLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduledQueryLastRunSummaryErrorReportLocationS3ReportLocation
              .fromMap,
        ),
      ),
    );
  }
}
