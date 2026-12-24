// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ComputeEnvironmentUpdatePolicy({
  /// Job timeout (in minutes) when the compute environment infrastructure is updated.
  final pulumi.Input<int?>? jobExecutionTimeoutMinutes,

  /// Whether jobs are automatically terminated when the compute environment infrastructure is updated.
  final pulumi.Input<bool?>? terminateJobsOnUpdate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobExecutionTimeoutMinutes': ?jobExecutionTimeoutMinutes,
      'terminateJobsOnUpdate': ?terminateJobsOnUpdate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobExecutionTimeoutMinutes: pulumi.decodeOptionalInput(
        map['jobExecutionTimeoutMinutes'],
        pulumi.decodeInt,
      ),
      terminateJobsOnUpdate: pulumi.decodeOptionalInput(
        map['terminateJobsOnUpdate'],
        pulumi.decodeBool,
      ),
    );
  }
}
