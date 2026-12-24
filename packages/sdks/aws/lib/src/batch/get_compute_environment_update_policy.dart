// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetComputeEnvironmentUpdatePolicy({
  /// Time, in minutes, that a job can run before the compute environment infrastructure is updated.
  required final pulumi.Input<int> jobExecutionTimeoutMinutes,

  /// Whether running jobs are terminated when the compute environment infrastructure is updated.
  required final pulumi.Input<bool> terminateJobsOnUpdate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobExecutionTimeoutMinutes': jobExecutionTimeoutMinutes,
      'terminateJobsOnUpdate': terminateJobsOnUpdate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobExecutionTimeoutMinutes: pulumi.decodeInput(
        map['jobExecutionTimeoutMinutes'],
        pulumi.decodeInt,
      ),
      terminateJobsOnUpdate: pulumi.decodeInput(
        map['terminateJobsOnUpdate'],
        pulumi.decodeBool,
      ),
    );
  }
}
