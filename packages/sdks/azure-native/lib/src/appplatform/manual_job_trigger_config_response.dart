// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for manual triggered job
class ManualJobTriggerConfigResponse {
  /// Number of parallel replicas of a job execution can run.
  final pulumi.Input<int?>? parallelism;

  /// Maximum number of retries before failing the job.
  final pulumi.Input<int?>? retryLimit;

  /// Maximum number of seconds an execution is allowed to run.
  final pulumi.Input<int?>? timeoutInSeconds;

  /// Type of job trigger
  /// Expected value is 'Manual'.
  final pulumi.Input<String> triggerType;

  /// Creates a new [ManualJobTriggerConfigResponse].
  /// [parallelism] Number of parallel replicas of a job execution can run.
  /// [retryLimit] Maximum number of retries before failing the job.
  /// [timeoutInSeconds] Maximum number of seconds an execution is allowed to run.
  /// [triggerType] Type of job trigger
  new({
    this.parallelism,
    this.retryLimit,
    this.timeoutInSeconds,
    pulumi.Input<String>? triggerType,
  }) : triggerType = triggerType ?? pulumi.Input.fromValue('Manual');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parallelism': ?parallelism,
      'retryLimit': ?retryLimit,
      'timeoutInSeconds': ?timeoutInSeconds,
      'triggerType': triggerType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parallelism: pulumi.decodeOptionalInput(
        map['parallelism'],
        pulumi.decodeInt,
      ),
      retryLimit: pulumi.decodeOptionalInput(
        map['retryLimit'],
        pulumi.decodeInt,
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      triggerType: pulumi.decodeInput(map['triggerType'], pulumi.decodeString),
    );
  }
}
