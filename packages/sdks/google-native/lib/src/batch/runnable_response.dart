// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'barrier_response.dart';
import 'container_response.dart';
import 'environment_response.dart';
import 'script_response.dart';

/// Runnable describes instructions for executing a specific script or container as part of a Task.
class const RunnableResponse({
  /// By default, after a Runnable fails, no further Runnable are executed. This flag indicates that this Runnable must be run even if the Task has already failed. This is useful for Runnables that copy output files off of the VM or for debugging. The always_run flag does not override the Task's overall max_run_duration. If the max_run_duration has expired then no further Runnables will execute, not even always_run Runnables.
  required final pulumi.Input<bool> alwaysRun,

  /// This flag allows a Runnable to continue running in the background while the Task executes subsequent Runnables. This is useful to provide services to other Runnables (or to provide debugging support tools like SSH servers).
  required final pulumi.Input<bool> background,

  /// Barrier runnable.
  required final pulumi.Input<BarrierResponse> barrier,

  /// Container runnable.
  required final pulumi.Input<ContainerResponse> container,

  /// Optional. DisplayName is an optional field that can be provided by the caller. If provided, it will be used in logs and other outputs to identify the script, making it easier for users to understand the logs. If not provided the index of the runnable will be used for outputs.
  required final pulumi.Input<String> displayName,

  /// Environment variables for this Runnable (overrides variables set for the whole Task or TaskGroup).
  required final pulumi.Input<EnvironmentResponse> environment,

  /// Normally, a non-zero exit status causes the Task to fail. This flag allows execution of other Runnables to continue instead.
  required final pulumi.Input<bool> ignoreExitStatus,

  /// Labels for this Runnable.
  required final pulumi.Input<Map<String, String>> labels,

  /// Script runnable.
  required final pulumi.Input<ScriptResponse> script,

  /// Timeout for this Runnable.
  required final pulumi.Input<String> timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alwaysRun': alwaysRun,
      'background': background,
      'barrier':
          pulumi.Input.mapInputValue<BarrierResponse, Map<String, dynamic>>(
            barrier,
            (value) => value.toMap(),
          ),
      'container':
          pulumi.Input.mapInputValue<ContainerResponse, Map<String, dynamic>>(
            container,
            (value) => value.toMap(),
          ),
      'displayName': displayName,
      'environment':
          pulumi.Input.mapInputValue<EnvironmentResponse, Map<String, dynamic>>(
            environment,
            (value) => value.toMap(),
          ),
      'ignoreExitStatus': ignoreExitStatus,
      'labels': labels,
      'script':
          pulumi.Input.mapInputValue<ScriptResponse, Map<String, dynamic>>(
            script,
            (value) => value.toMap(),
          ),
      'timeout': timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alwaysRun: pulumi.decodeInput(map['alwaysRun'], pulumi.decodeBool),
      background: pulumi.decodeInput(map['background'], pulumi.decodeBool),
      barrier: pulumi.decodeObjectInput(
        map['barrier'],
        BarrierResponse.fromMap,
      ),
      container: pulumi.decodeObjectInput(
        map['container'],
        ContainerResponse.fromMap,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      environment: pulumi.decodeObjectInput(
        map['environment'],
        EnvironmentResponse.fromMap,
      ),
      ignoreExitStatus: pulumi.decodeInput(
        map['ignoreExitStatus'],
        pulumi.decodeBool,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      script: pulumi.decodeObjectInput(map['script'], ScriptResponse.fromMap),
      timeout: pulumi.decodeInput(map['timeout'], pulumi.decodeString),
    );
  }
}
