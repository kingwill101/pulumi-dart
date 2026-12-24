// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_reference_response.dart';
import 'google_cloud_run_v1_condition_response.dart';

/// JobStatus represents the current state of a Job.
class const JobStatusResponse({
  /// Conditions communicate information about ongoing/complete reconciliation processes that bring the "spec" inline with the observed state of the world. Job-specific conditions include: * `Ready`: `True` when the job is ready to be executed.
  required final pulumi.Input<List<GoogleCloudRunV1ConditionResponse>>
  conditions,

  /// Number of executions created for this job.
  required final pulumi.Input<int> executionCount,

  /// A pointer to the most recently created execution for this job. This is set regardless of the eventual state of the execution.
  required final pulumi.Input<ExecutionReferenceResponse>
  latestCreatedExecution,

  /// The 'generation' of the job that was last processed by the controller.
  required final pulumi.Input<int> observedGeneration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRunV1ConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRunV1ConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executionCount': executionCount,
      'latestCreatedExecution':
          pulumi.Input.mapInputValue<
            ExecutionReferenceResponse,
            Map<String, dynamic>
          >(latestCreatedExecution, (value) => value.toMap()),
      'observedGeneration': observedGeneration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV1ConditionResponse.fromMap,
        ),
      ),
      executionCount: pulumi.decodeInput(
        map['executionCount'],
        pulumi.decodeInt,
      ),
      latestCreatedExecution: pulumi.decodeObjectInput(
        map['latestCreatedExecution'],
        ExecutionReferenceResponse.fromMap,
      ),
      observedGeneration: pulumi.decodeInput(
        map['observedGeneration'],
        pulumi.decodeInt,
      ),
    );
  }
}
