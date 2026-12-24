// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_orchestration_state_current_iteration_state.dart';
import 'v2_policy_orchestrator_orchestration_state_previous_iteration_state.dart';

class const V2PolicyOrchestratorOrchestrationState({
  /// (Output)
  /// Describes the state of a single iteration of the orchestrator.
  /// Structure is documented below.
  final pulumi.Input<
    List<V2PolicyOrchestratorOrchestrationStateCurrentIterationState>?
  >?
  currentIterationStates,

  /// Describes the state of a single iteration of the orchestrator.
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorOrchestrationStatePreviousIterationState?
  >?
  previousIterationState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentIterationStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<V2PolicyOrchestratorOrchestrationStateCurrentIterationState>,
            List<Map<String, dynamic>>
          >(
            currentIterationStates,
            (value) =>
                pulumi.Input.encodeList<
                  V2PolicyOrchestratorOrchestrationStateCurrentIterationState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'previousIterationState':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorOrchestrationStatePreviousIterationState,
            Map<String, dynamic>
          >(previousIterationState, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentIterationStates: pulumi.decodeOptionalInput(
        map['currentIterationStates'],
        (value) => pulumi.decodeObjectList(
          value,
          V2PolicyOrchestratorOrchestrationStateCurrentIterationState.fromMap,
        ),
      ),
      previousIterationState: pulumi.decodeOptionalObjectInput(
        map['previousIterationState'],
        V2PolicyOrchestratorOrchestrationStatePreviousIterationState.fromMap,
      ),
    );
  }
}
