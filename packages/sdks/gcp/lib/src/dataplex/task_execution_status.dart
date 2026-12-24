// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_execution_status_latest_job.dart';

class const TaskExecutionStatus({
  /// (Output)
  /// latest job execution.
  /// Structure is documented below.
  final pulumi.Input<List<TaskExecutionStatusLatestJob>?>? latestJobs,

  /// (Output)
  /// Last update time of the status.
  final pulumi.Input<String?>? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latestJobs':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskExecutionStatusLatestJob>,
            List<Map<String, dynamic>>
          >(
            latestJobs,
            (value) =>
                pulumi.Input.encodeList<
                  TaskExecutionStatusLatestJob,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latestJobs: pulumi.decodeOptionalInput(
        map['latestJobs'],
        (value) => pulumi.decodeObjectList(
          value,
          TaskExecutionStatusLatestJob.fromMap,
        ),
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
