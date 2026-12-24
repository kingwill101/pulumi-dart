// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Critical past job details of the migration item.
class const CriticalJobHistoryDetailsResponse({
  /// The ARM Id of the job being executed.
  required final pulumi.Input<String> jobId,

  /// The job name.
  required final pulumi.Input<String> jobName,

  /// The job state.
  required final pulumi.Input<String> jobStatus,

  /// The start time of the job.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobId': jobId,
      'jobName': jobName,
      'jobStatus': jobStatus,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      jobStatus: pulumi.decodeInput(map['jobStatus'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
