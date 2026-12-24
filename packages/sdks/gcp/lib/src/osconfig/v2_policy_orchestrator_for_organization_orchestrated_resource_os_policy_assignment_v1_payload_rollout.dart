// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_for_organization_orchestrated_resource_os_policy_assignment_v1_payload_rollout_disruption_budget.dart';

class const V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadRollout({
  /// Message encapsulating a value that can be either absolute ("fixed") or
  /// relative ("percent") to a value.
  /// Structure is documented below.
  required final pulumi.Input<
    V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadRolloutDisruptionBudget
  >
  disruptionBudget,

  /// Required. This determines the minimum duration of time to wait after the
  /// configuration changes are applied through the current rollout. A
  /// VM continues to count towards the `disruptionBudget` at least
  /// until this duration of time has passed after configuration changes are
  /// applied.
  required final pulumi.Input<String> minWaitDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disruptionBudget':
          pulumi.Input.mapInputValue<
            V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadRolloutDisruptionBudget,
            Map<String, dynamic>
          >(disruptionBudget, (value) => value.toMap()),
      'minWaitDuration': minWaitDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disruptionBudget: pulumi.decodeObjectInput(
        map['disruptionBudget'],
        V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadRolloutDisruptionBudget
            .fromMap,
      ),
      minWaitDuration: pulumi.decodeInput(
        map['minWaitDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
