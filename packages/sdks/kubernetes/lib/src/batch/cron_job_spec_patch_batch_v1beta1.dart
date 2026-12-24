// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_spec_patch_batch_v1beta1.dart';

/// CronJobSpec describes how the job execution will look like and when it will actually run.
class const CronJobSpecPatchBatchV1beta1({
  /// Specifies how to treat concurrent executions of a Job. Valid values are: - "Allow" (default): allows CronJobs to run concurrently; - "Forbid": forbids concurrent runs, skipping next run if previous run hasn't finished yet; - "Replace": cancels currently running job and replaces it with a new one
  final pulumi.Input<String?>? concurrencyPolicy,

  /// The number of failed finished jobs to retain. This is a pointer to distinguish between explicit zero and not specified. Defaults to 1.
  final pulumi.Input<int?>? failedJobsHistoryLimit,

  /// Specifies the job that will be created when executing a CronJob.
  final pulumi.Input<JobTemplateSpecPatchBatchV1beta1?>? jobTemplate,

  /// The schedule in Cron format, see https://en.wikipedia.org/wiki/Cron.
  final pulumi.Input<String?>? schedule,

  /// Optional deadline in seconds for starting the job if it misses scheduled time for any reason.  Missed jobs executions will be counted as failed ones.
  final pulumi.Input<int?>? startingDeadlineSeconds,

  /// The number of successful finished jobs to retain. This is a pointer to distinguish between explicit zero and not specified. Defaults to 3.
  final pulumi.Input<int?>? successfulJobsHistoryLimit,

  /// This flag tells the controller to suspend subsequent executions, it does not apply to already started executions.  Defaults to false.
  final pulumi.Input<bool?>? suspend,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'concurrencyPolicy': ?concurrencyPolicy,
      'failedJobsHistoryLimit': ?failedJobsHistoryLimit,
      'jobTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateSpecPatchBatchV1beta1,
            Map<String, dynamic>
          >(jobTemplate, (value) => value.toMap()),
      'schedule': ?schedule,
      'startingDeadlineSeconds': ?startingDeadlineSeconds,
      'successfulJobsHistoryLimit': ?successfulJobsHistoryLimit,
      'suspend': ?suspend,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrencyPolicy: pulumi.decodeOptionalInput(
        map['concurrencyPolicy'],
        pulumi.decodeString,
      ),
      failedJobsHistoryLimit: pulumi.decodeOptionalInput(
        map['failedJobsHistoryLimit'],
        pulumi.decodeInt,
      ),
      jobTemplate: pulumi.decodeOptionalObjectInput(
        map['jobTemplate'],
        JobTemplateSpecPatchBatchV1beta1.fromMap,
      ),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      startingDeadlineSeconds: pulumi.decodeOptionalInput(
        map['startingDeadlineSeconds'],
        pulumi.decodeInt,
      ),
      successfulJobsHistoryLimit: pulumi.decodeOptionalInput(
        map['successfulJobsHistoryLimit'],
        pulumi.decodeInt,
      ),
      suspend: pulumi.decodeOptionalInput(map['suspend'], pulumi.decodeBool),
    );
  }
}
