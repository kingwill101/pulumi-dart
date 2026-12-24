// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fixed_or_percent_response_osconfig_v1alpha.dart';

/// Message to configure the rollout at the zonal level for the OS policy assignment.
class const OSPolicyAssignmentRolloutResponseOsconfigV1alpha({
  /// The maximum number (or percentage) of VMs per zone to disrupt at any given moment.
  required final pulumi.Input<FixedOrPercentResponseOsconfigV1alpha>
  disruptionBudget,

  /// This determines the minimum duration of time to wait after the configuration changes are applied through the current rollout. A VM continues to count towards the `disruption_budget` at least until this duration of time has passed after configuration changes are applied.
  required final pulumi.Input<String> minWaitDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disruptionBudget':
          pulumi.Input.mapInputValue<
            FixedOrPercentResponseOsconfigV1alpha,
            Map<String, dynamic>
          >(disruptionBudget, (value) => value.toMap()),
      'minWaitDuration': minWaitDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disruptionBudget: pulumi.decodeObjectInput(
        map['disruptionBudget'],
        FixedOrPercentResponseOsconfigV1alpha.fromMap,
      ),
      minWaitDuration: pulumi.decodeInput(
        map['minWaitDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
