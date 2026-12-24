// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'child_rollout_jobs_response.dart';
import 'deployment_jobs_response.dart';

/// Phase represents a collection of jobs that are logically grouped together for a `Rollout`.
class const PhaseResponse({
  /// ChildRollout job composition.
  required final pulumi.Input<ChildRolloutJobsResponse> childRolloutJobs,

  /// Deployment job composition.
  required final pulumi.Input<DeploymentJobsResponse> deploymentJobs,

  /// Additional information on why the Phase was skipped, if available.
  required final pulumi.Input<String> skipMessage,

  /// Current state of the Phase.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childRolloutJobs':
          pulumi.Input.mapInputValue<
            ChildRolloutJobsResponse,
            Map<String, dynamic>
          >(childRolloutJobs, (value) => value.toMap()),
      'deploymentJobs':
          pulumi.Input.mapInputValue<
            DeploymentJobsResponse,
            Map<String, dynamic>
          >(deploymentJobs, (value) => value.toMap()),
      'skipMessage': skipMessage,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childRolloutJobs: pulumi.decodeObjectInput(
        map['childRolloutJobs'],
        ChildRolloutJobsResponse.fromMap,
      ),
      deploymentJobs: pulumi.decodeObjectInput(
        map['deploymentJobs'],
        DeploymentJobsResponse.fromMap,
      ),
      skipMessage: pulumi.decodeInput(map['skipMessage'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
