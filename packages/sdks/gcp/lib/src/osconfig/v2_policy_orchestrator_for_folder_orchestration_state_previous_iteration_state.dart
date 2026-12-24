// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_for_folder_orchestration_state_previous_iteration_state_error.dart';

class const V2PolicyOrchestratorForFolderOrchestrationStatePreviousIterationState({
  /// (Output)
  /// The `Status` type defines a logical error model that is suitable for
  /// different programming environments, including REST APIs and RPC APIs. It is
  /// used by [gRPC](https://github.com/grpc). Each `Status` message contains
  /// three pieces of data: error code, error message, and error details.
  /// You can find out more about this error model and how to work with it in the
  /// [API Design Guide](https://cloud.google.com/apis/design/errors).
  /// Structure is documented below.
  final pulumi.Input<
    List<
      V2PolicyOrchestratorForFolderOrchestrationStatePreviousIterationStateError
    >?
  >?
  errors,

  /// (Output)
  /// Number of orchestration actions which failed so far. For more details,
  /// query the Cloud Logs.
  final pulumi.Input<String?>? failedActions,

  /// (Output)
  /// Finish time of the wave iteration.
  final pulumi.Input<String?>? finishTime,

  /// (Output)
  /// Overall number of actions done by the orchestrator so far.
  final pulumi.Input<String?>? performedActions,

  /// (Output)
  /// An estimated percentage of the progress. Number between 0 and 100.
  final pulumi.Input<double?>? progress,

  /// (Output)
  /// Handle to the Progressive Rollouts API rollout resource, which contains
  /// detailed information about a particular orchestration iteration.
  final pulumi.Input<String?>? rolloutResource,

  /// (Output)
  /// Start time of the wave iteration.
  final pulumi.Input<String?>? startTime,

  /// State of the orchestrator. Can be updated to change orchestrator behaviour.
  /// Allowed values:
  /// - `ACTIVE` - orchestrator is actively looking for actions to be taken.
  /// - `STOPPED` - orchestrator won't make any changes.
  /// Note: There might be more states added in the future. We use string here
  /// instead of an enum, to avoid the need of propagating new states to all the
  /// client code.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errors':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2PolicyOrchestratorForFolderOrchestrationStatePreviousIterationStateError
            >,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  V2PolicyOrchestratorForFolderOrchestrationStatePreviousIterationStateError,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'failedActions': ?failedActions,
      'finishTime': ?finishTime,
      'performedActions': ?performedActions,
      'progress': ?progress,
      'rolloutResource': ?rolloutResource,
      'startTime': ?startTime,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errors: pulumi.decodeOptionalInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(
          value,
          V2PolicyOrchestratorForFolderOrchestrationStatePreviousIterationStateError
              .fromMap,
        ),
      ),
      failedActions: pulumi.decodeOptionalInput(
        map['failedActions'],
        pulumi.decodeString,
      ),
      finishTime: pulumi.decodeOptionalInput(
        map['finishTime'],
        pulumi.decodeString,
      ),
      performedActions: pulumi.decodeOptionalInput(
        map['performedActions'],
        pulumi.decodeString,
      ),
      progress: pulumi.decodeOptionalInput(
        map['progress'],
        pulumi.decodeNumber,
      ),
      rolloutResource: pulumi.decodeOptionalInput(
        map['rolloutResource'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
