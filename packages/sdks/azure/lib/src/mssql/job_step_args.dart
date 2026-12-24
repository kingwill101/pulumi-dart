// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_step_output_target.dart';

/// {@template pulumi_mssql_job_step_job_step_args_doc}
/// The set of arguments for JobStep.
/// {@endtemplate}
/// {@macro pulumi_mssql_job_step_job_step_args_doc}
class const JobStepArgs({
  /// The initial retry interval in seconds. Defaults to `1`.
  final pulumi.Input<int?>? initialRetryIntervalSeconds,

  /// The ID of the Elastic Job Credential to use when executing this Elastic Job Step. Omit this argument to run the step under the Job Agent's managed identity (user-assigned).
  ///
  /// &gt; **Note:** Once set, `jobCredentialId` cannot be removed. Removing the credential will force a new resource to be created.
  final pulumi.Input<String?>? jobCredentialId,

  /// The ID of the Elastic Job. Changing this forces a new Elastic Job Step to be created.
  required final pulumi.Input<String> jobId,

  /// The index at which to insert this Elastic Job Step into the Elastic Job.
  ///
  /// &gt; **Note:** This value must be greater than or equal to 1 and less than or equal to the number of job steps in the Elastic Job.
  required final pulumi.Input<int> jobStepIndex,

  /// The ID of the Elastic Job Target Group.
  required final pulumi.Input<String> jobTargetGroupId,

  /// The maximum retry interval in seconds. Defaults to `120`.
  ///
  /// &gt; **Note:** `maximumRetryIntervalSeconds` must be greater than `initialRetryIntervalSeconds`.
  final pulumi.Input<int?>? maximumRetryIntervalSeconds,

  /// The name which should be used for this Elastic Job Step. Changing this forces a new Elastic Job Step to be created.
  final pulumi.Input<String?>? name,

  /// An `outputTarget` block as defined below.
  final pulumi.Input<JobStepOutputTarget?>? outputTarget,

  /// The number of retry attempts. Defaults to `10`.
  final pulumi.Input<int?>? retryAttempts,

  /// The multiplier for time between retries. Defaults to `2.0`.
  final pulumi.Input<double?>? retryIntervalBackoffMultiplier,

  /// The T-SQL script to be executed by this Elastic Job Step.
  ///
  /// &gt; **Note:** While Azure places no restrictions on the script provided here, it is recommended to ensure the script is idempotent.
  required final pulumi.Input<String> sqlScript,

  /// The execution timeout in seconds for this Elastic Job Step. Defaults to `43200`.
  final pulumi.Input<int?>? timeoutSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialRetryIntervalSeconds': ?initialRetryIntervalSeconds,
      'jobCredentialId': ?jobCredentialId,
      'jobId': jobId,
      'jobStepIndex': jobStepIndex,
      'jobTargetGroupId': jobTargetGroupId,
      'maximumRetryIntervalSeconds': ?maximumRetryIntervalSeconds,
      'name': ?name,
      'outputTarget':
          ?pulumi.Input.mapOptionalInputValue<
            JobStepOutputTarget,
            Map<String, dynamic>
          >(outputTarget, (value) => value.toMap()),
      'retryAttempts': ?retryAttempts,
      'retryIntervalBackoffMultiplier': ?retryIntervalBackoffMultiplier,
      'sqlScript': sqlScript,
      'timeoutSeconds': ?timeoutSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialRetryIntervalSeconds: pulumi.decodeOptionalInput(
        map['initialRetryIntervalSeconds'],
        pulumi.decodeInt,
      ),
      jobCredentialId: pulumi.decodeOptionalInput(
        map['jobCredentialId'],
        pulumi.decodeString,
      ),
      jobId: pulumi.decodeInput(map['jobId'], pulumi.decodeString),
      jobStepIndex: pulumi.decodeInput(map['jobStepIndex'], pulumi.decodeInt),
      jobTargetGroupId: pulumi.decodeInput(
        map['jobTargetGroupId'],
        pulumi.decodeString,
      ),
      maximumRetryIntervalSeconds: pulumi.decodeOptionalInput(
        map['maximumRetryIntervalSeconds'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputTarget: pulumi.decodeOptionalObjectInput(
        map['outputTarget'],
        JobStepOutputTarget.fromMap,
      ),
      retryAttempts: pulumi.decodeOptionalInput(
        map['retryAttempts'],
        pulumi.decodeInt,
      ),
      retryIntervalBackoffMultiplier: pulumi.decodeOptionalInput(
        map['retryIntervalBackoffMultiplier'],
        pulumi.decodeNumber,
      ),
      sqlScript: pulumi.decodeInput(map['sqlScript'], pulumi.decodeString),
      timeoutSeconds: pulumi.decodeOptionalInput(
        map['timeoutSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
