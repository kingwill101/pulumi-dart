// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_response.dart';

/// Deployment job composition.
class const DeploymentJobsResponse({
  /// The deploy Job. This is the deploy job in the phase.
  required final pulumi.Input<JobResponse> deployJob,

  /// The postdeploy Job, which is the last job on the phase.
  required final pulumi.Input<JobResponse> postdeployJob,

  /// The predeploy Job, which is the first job on the phase.
  required final pulumi.Input<JobResponse> predeployJob,

  /// The verify Job. Runs after a deploy if the deploy succeeds.
  required final pulumi.Input<JobResponse> verifyJob,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deployJob':
          pulumi.Input.mapInputValue<JobResponse, Map<String, dynamic>>(
            deployJob,
            (value) => value.toMap(),
          ),
      'postdeployJob':
          pulumi.Input.mapInputValue<JobResponse, Map<String, dynamic>>(
            postdeployJob,
            (value) => value.toMap(),
          ),
      'predeployJob':
          pulumi.Input.mapInputValue<JobResponse, Map<String, dynamic>>(
            predeployJob,
            (value) => value.toMap(),
          ),
      'verifyJob':
          pulumi.Input.mapInputValue<JobResponse, Map<String, dynamic>>(
            verifyJob,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deployJob: pulumi.decodeObjectInput(
        map['deployJob'],
        JobResponse.fromMap,
      ),
      postdeployJob: pulumi.decodeObjectInput(
        map['postdeployJob'],
        JobResponse.fromMap,
      ),
      predeployJob: pulumi.decodeObjectInput(
        map['predeployJob'],
        JobResponse.fromMap,
      ),
      verifyJob: pulumi.decodeObjectInput(
        map['verifyJob'],
        JobResponse.fromMap,
      ),
    );
  }
}
