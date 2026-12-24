// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_for_folder_orchestration_state_current_iteration_state.dart';
import 'v2_policy_orchestrator_for_folder_orchestration_state_previous_iteration_state.dart';

class const V2PolicyOrchestratorForFolderOrchestrationState({
  /// (Output)
  /// Describes the state of a single iteration of the orchestrator.
  /// Structure is documented below.
  final pulumi.Input<
    List<V2PolicyOrchestratorForFolderOrchestrationStateCurrentIterationState>?
  >?
  currentIterationStates,

  /// (Output)
  /// Describes the state of a single iteration of the orchestrator.
  /// Structure is documented below.
  final pulumi.Input<
    List<V2PolicyOrchestratorForFolderOrchestrationStatePreviousIterationState>?
  >?
  previousIterationStates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentIterationStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2PolicyOrchestratorForFolderOrchestrationStateCurrentIterationState
            >,
            List<Map<String, dynamic>>
          >(
            currentIterationStates,
            (value) =>
                pulumi.Input.encodeList<
                  V2PolicyOrchestratorForFolderOrchestrationStateCurrentIterationState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'previousIterationStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2PolicyOrchestratorForFolderOrchestrationStatePreviousIterationState
            >,
            List<Map<String, dynamic>>
          >(
            previousIterationStates,
            (value) =>
                pulumi.Input.encodeList<
                  V2PolicyOrchestratorForFolderOrchestrationStatePreviousIterationState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentIterationStates: pulumi.decodeOptionalInput(
        map['currentIterationStates'],
        (value) => pulumi.decodeObjectList(
          value,
          V2PolicyOrchestratorForFolderOrchestrationStateCurrentIterationState
              .fromMap,
        ),
      ),
      previousIterationStates: pulumi.decodeOptionalInput(
        map['previousIterationStates'],
        (value) => pulumi.decodeObjectList(
          value,
          V2PolicyOrchestratorForFolderOrchestrationStatePreviousIterationState
              .fromMap,
        ),
      ),
    );
  }
}
