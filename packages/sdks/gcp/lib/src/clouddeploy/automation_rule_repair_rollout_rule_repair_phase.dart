// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_repair_rollout_rule_repair_phase_retry.dart';
import 'automation_rule_repair_rollout_rule_repair_phase_rollback.dart';

class const AutomationRuleRepairRolloutRuleRepairPhase({
  /// Optional. Retries a failed job.
  /// Structure is documented below.
  final pulumi.Input<AutomationRuleRepairRolloutRuleRepairPhaseRetry?>? retry,

  /// Optional. Rolls back a Rollout.
  /// Structure is documented below.
  final pulumi.Input<AutomationRuleRepairRolloutRuleRepairPhaseRollback?>?
  rollback,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'retry':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRuleRepairRolloutRuleRepairPhaseRetry,
            Map<String, dynamic>
          >(retry, (value) => value.toMap()),
      'rollback':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRuleRepairRolloutRuleRepairPhaseRollback,
            Map<String, dynamic>
          >(rollback, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retry: pulumi.decodeOptionalObjectInput(
        map['retry'],
        AutomationRuleRepairRolloutRuleRepairPhaseRetry.fromMap,
      ),
      rollback: pulumi.decodeOptionalObjectInput(
        map['rollback'],
        AutomationRuleRepairRolloutRuleRepairPhaseRollback.fromMap,
      ),
    );
  }
}
