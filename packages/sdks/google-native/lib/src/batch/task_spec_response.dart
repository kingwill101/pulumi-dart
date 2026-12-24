// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_resource_response.dart';
import 'environment_response.dart';
import 'lifecycle_policy_response.dart';
import 'runnable_response.dart';
import 'volume_response.dart';

/// Spec of a task
class const TaskSpecResponse({
  /// ComputeResource requirements.
  required final pulumi.Input<ComputeResourceResponse> computeResource,

  /// Environment variables to set before running the Task.
  required final pulumi.Input<EnvironmentResponse> environment,

  /// Deprecated: please use environment(non-plural) instead.
  required final pulumi.Input<Map<String, String>> environments,

  /// Lifecycle management schema when any task in a task group is failed. Currently we only support one lifecycle policy. When the lifecycle policy condition is met, the action in the policy will execute. If task execution result does not meet with the defined lifecycle policy, we consider it as the default policy. Default policy means if the exit code is 0, exit task. If task ends with non-zero exit code, retry the task with max_retry_count.
  required final pulumi.Input<List<LifecyclePolicyResponse>> lifecyclePolicies,

  /// Maximum number of retries on failures. The default, 0, which means never retry. The valid value range is [0, 10].
  required final pulumi.Input<int> maxRetryCount,

  /// Maximum duration the task should run. The task will be killed and marked as FAILED if over this limit.
  required final pulumi.Input<String> maxRunDuration,

  /// The sequence of scripts or containers to run for this Task. Each Task using this TaskSpec executes its list of runnables in order. The Task succeeds if all of its runnables either exit with a zero status or any that exit with a non-zero status have the ignore_exit_status flag. Background runnables are killed automatically (if they have not already exited) a short time after all foreground runnables have completed. Even though this is likely to result in a non-zero exit status for the background runnable, these automatic kills are not treated as Task failures.
  required final pulumi.Input<List<RunnableResponse>> runnables,

  /// Volumes to mount before running Tasks using this TaskSpec.
  required final pulumi.Input<List<VolumeResponse>> volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeResource':
          pulumi.Input.mapInputValue<
            ComputeResourceResponse,
            Map<String, dynamic>
          >(computeResource, (value) => value.toMap()),
      'environment':
          pulumi.Input.mapInputValue<EnvironmentResponse, Map<String, dynamic>>(
            environment,
            (value) => value.toMap(),
          ),
      'environments': environments,
      'lifecyclePolicies':
          pulumi.Input.mapInputValue<
            List<LifecyclePolicyResponse>,
            List<Map<String, dynamic>>
          >(
            lifecyclePolicies,
            (value) =>
                pulumi.Input.encodeList<
                  LifecyclePolicyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maxRetryCount': maxRetryCount,
      'maxRunDuration': maxRunDuration,
      'runnables':
          pulumi.Input.mapInputValue<
            List<RunnableResponse>,
            List<Map<String, dynamic>>
          >(
            runnables,
            (value) =>
                pulumi.Input.encodeList<RunnableResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'volumes':
          pulumi.Input.mapInputValue<
            List<VolumeResponse>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<VolumeResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeResource: pulumi.decodeObjectInput(
        map['computeResource'],
        ComputeResourceResponse.fromMap,
      ),
      environment: pulumi.decodeObjectInput(
        map['environment'],
        EnvironmentResponse.fromMap,
      ),
      environments: pulumi.decodeInput(
        map['environments'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifecyclePolicies: pulumi.decodeInput(
        map['lifecyclePolicies'],
        (value) =>
            pulumi.decodeObjectList(value, LifecyclePolicyResponse.fromMap),
      ),
      maxRetryCount: pulumi.decodeInput(map['maxRetryCount'], pulumi.decodeInt),
      maxRunDuration: pulumi.decodeInput(
        map['maxRunDuration'],
        pulumi.decodeString,
      ),
      runnables: pulumi.decodeInput(
        map['runnables'],
        (value) => pulumi.decodeObjectList(value, RunnableResponse.fromMap),
      ),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, VolumeResponse.fromMap),
      ),
    );
  }
}
