// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'os_policy_assignment_rollout_disruption_budget.dart';

class const OsPolicyAssignmentRollout({
  /// The maximum number (or percentage) of VMs
  /// per zone to disrupt at any given moment. Structure is
  /// documented below.
  required final pulumi.Input<OsPolicyAssignmentRolloutDisruptionBudget>
  disruptionBudget,

  /// This determines the minimum duration of
  /// time to wait after the configuration changes are applied through the current
  /// rollout. A VM continues to count towards the `disruptionBudget` at least
  /// until this duration of time has passed after configuration changes are
  /// applied.
  required final pulumi.Input<String> minWaitDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disruptionBudget':
          pulumi.Input.mapInputValue<
            OsPolicyAssignmentRolloutDisruptionBudget,
            Map<String, dynamic>
          >(disruptionBudget, (value) => value.toMap()),
      'minWaitDuration': minWaitDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disruptionBudget: pulumi.decodeObjectInput(
        map['disruptionBudget'],
        OsPolicyAssignmentRolloutDisruptionBudget.fromMap,
      ),
      minWaitDuration: pulumi.decodeInput(
        map['minWaitDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
