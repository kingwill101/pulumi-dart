// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Current job details of the migration item.
class const CurrentJobDetailsResponse({
  /// The ARM Id of the job being executed.
  required final pulumi.Input<String> jobId,

  /// The job name.
  required final pulumi.Input<String> jobName,

  /// The start time of the job.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobId': jobId,
      'jobName': jobName,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      jobName: pulumi.decodeInput(map['jobName'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
