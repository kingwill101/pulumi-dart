// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postdeploy_job_response.dart';
import 'predeploy_job_response.dart';

/// Job represents an operation for a `Rollout`.
class const JobResponse({
  /// An advanceChildRollout Job.
  required final pulumi.Input<Map<String, dynamic>> advanceChildRolloutJob,

  /// A createChildRollout Job.
  required final pulumi.Input<Map<String, dynamic>> createChildRolloutJob,

  /// A deploy Job.
  required final pulumi.Input<Map<String, dynamic>> deployJob,

  /// The name of the `JobRun` responsible for the most recent invocation of this Job.
  required final pulumi.Input<String> jobRun,

  /// A postdeploy Job.
  required final pulumi.Input<PostdeployJobResponse> postdeployJob,

  /// A predeploy Job.
  required final pulumi.Input<PredeployJobResponse> predeployJob,

  /// Additional information on why the Job was skipped, if available.
  required final pulumi.Input<String> skipMessage,

  /// The current state of the Job.
  required final pulumi.Input<String> state,

  /// A verify Job.
  required final pulumi.Input<Map<String, dynamic>> verifyJob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advanceChildRolloutJob': advanceChildRolloutJob,
      'createChildRolloutJob': createChildRolloutJob,
      'deployJob': deployJob,
      'jobRun': jobRun,
      'postdeployJob':
          pulumi.Input.mapInputValue<
            PostdeployJobResponse,
            Map<String, dynamic>
          >(postdeployJob, (value) => value.toMap()),
      'predeployJob':
          pulumi.Input.mapInputValue<
            PredeployJobResponse,
            Map<String, dynamic>
          >(predeployJob, (value) => value.toMap()),
      'skipMessage': skipMessage,
      'state': state,
      'verifyJob': verifyJob,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advanceChildRolloutJob: pulumi.decodeInput(
        map['advanceChildRolloutJob'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      createChildRolloutJob: pulumi.decodeInput(
        map['createChildRolloutJob'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      deployJob: pulumi.decodeInput(
        map['deployJob'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      jobRun: pulumi.decodeInput(map['jobRun'], pulumi.decodeString),
      postdeployJob: pulumi.decodeObjectInput(
        map['postdeployJob'],
        PostdeployJobResponse.fromMap,
      ),
      predeployJob: pulumi.decodeObjectInput(
        map['predeployJob'],
        PredeployJobResponse.fromMap,
      ),
      skipMessage: pulumi.decodeInput(map['skipMessage'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      verifyJob: pulumi.decodeInput(
        map['verifyJob'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
