// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_streamanalytics_job_schedule_job_schedule_args_doc}
/// The set of arguments for JobSchedule.
/// {@endtemplate}
/// {@macro pulumi_streamanalytics_job_schedule_job_schedule_args_doc}
class const JobScheduleArgs({
  /// The starting mode of the Stream Analytics Job. Possible values are `JobStartTime`, `CustomTime` and `LastOutputEventTime`.
  ///
  /// &gt; **Note:** Setting `startMode` to `LastOutputEventTime` is only possible if the job had been previously started and produced output.
  required final pulumi.Input<String> startMode,

  /// The time in ISO8601 format at which the Stream Analytics Job should be started e.g. `2022-04-01T00:00:00Z`. This property can only be specified if `startMode` is set to `CustomTime`
  final pulumi.Input<String?>? startTime,

  /// The ID of the Stream Analytics Job that should be scheduled or started. Changing this forces a new resource to be created.
  required final pulumi.Input<String> streamAnalyticsJobId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'startMode': startMode,
      'startTime': ?startTime,
      'streamAnalyticsJobId': streamAnalyticsJobId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startMode: pulumi.decodeInput(map['startMode'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      streamAnalyticsJobId: pulumi.decodeInput(
        map['streamAnalyticsJobId'],
        pulumi.decodeString,
      ),
    );
  }
}
