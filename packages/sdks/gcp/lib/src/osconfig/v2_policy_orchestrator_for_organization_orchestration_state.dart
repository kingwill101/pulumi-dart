// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_for_organization_orchestration_state_current_iteration_state.dart';
import 'v2_policy_orchestrator_for_organization_orchestration_state_previous_iteration_state.dart';

class const V2PolicyOrchestratorForOrganizationOrchestrationState({
  /// (Output)
  /// Describes the state of a single iteration of the orchestrator.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      V2PolicyOrchestratorForOrganizationOrchestrationStateCurrentIterationState
    >?
  >?
  currentIterationStates,

  /// Describes the state of a single iteration of the orchestrator.
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForOrganizationOrchestrationStatePreviousIterationState?
  >?
  previousIterationState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentIterationStates':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              V2PolicyOrchestratorForOrganizationOrchestrationStateCurrentIterationState
            >,
            List<Map<String, dynamic>>
          >(
            currentIterationStates,
            (value) =>
                pulumi.Input.encodeList<
                  V2PolicyOrchestratorForOrganizationOrchestrationStateCurrentIterationState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'previousIterationState':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForOrganizationOrchestrationStatePreviousIterationState,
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
          V2PolicyOrchestratorForOrganizationOrchestrationStateCurrentIterationState
              .fromMap,
        ),
      ),
      previousIterationState: pulumi.decodeOptionalObjectInput(
        map['previousIterationState'],
        V2PolicyOrchestratorForOrganizationOrchestrationStatePreviousIterationState
            .fromMap,
      ),
    );
  }
}
