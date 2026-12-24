// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomationRuleRepairRolloutRuleRepairPhaseRollback({
  /// Optional. The starting phase ID for the Rollout. If unspecified, the Rollout will start in the stable phase.
  final pulumi.Input<String?>? destinationPhase,

  /// Optional. If pending rollout exists on the target, the rollback operation will be aborted.
  final pulumi.Input<bool?>? disableRollbackIfRolloutPending,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationPhase': ?destinationPhase,
      'disableRollbackIfRolloutPending': ?disableRollbackIfRolloutPending,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationPhase: pulumi.decodeOptionalInput(
        map['destinationPhase'],
        pulumi.decodeString,
      ),
      disableRollbackIfRolloutPending: pulumi.decodeOptionalInput(
        map['disableRollbackIfRolloutPending'],
        pulumi.decodeBool,
      ),
    );
  }
}
