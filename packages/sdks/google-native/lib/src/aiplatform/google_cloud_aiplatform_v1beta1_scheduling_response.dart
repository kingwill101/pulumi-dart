// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// All parameters related to queuing and scheduling of custom jobs.
class const GoogleCloudAiplatformV1beta1SchedulingResponse({
  /// Optional. Indicates if the job should retry for internal errors after the job starts running. If true, overrides `Scheduling.restart_job_on_worker_restart` to false.
  required final pulumi.Input<bool> disableRetries,

  /// Restarts the entire CustomJob if a worker gets restarted. This feature can be used by distributed training jobs that are not resilient to workers leaving and joining a job.
  required final pulumi.Input<bool> restartJobOnWorkerRestart,

  /// The maximum job running time. The default is 7 days.
  required final pulumi.Input<String> timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableRetries': disableRetries,
      'restartJobOnWorkerRestart': restartJobOnWorkerRestart,
      'timeout': timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableRetries: pulumi.decodeInput(
        map['disableRetries'],
        pulumi.decodeBool,
      ),
      restartJobOnWorkerRestart: pulumi.decodeInput(
        map['restartJobOnWorkerRestart'],
        pulumi.decodeBool,
      ),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
    );
  }
}
