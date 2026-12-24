// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'advance_rollout_rule_response.dart';
import 'promote_release_rule_response.dart';
import 'repair_rollout_rule_response.dart';

/// `AutomationRule` defines the automation activities.
class const AutomationRuleResponse({
  /// Optional. The `AdvanceRolloutRule` will automatically advance a successful Rollout.
  required final pulumi.Input<AdvanceRolloutRuleResponse> advanceRolloutRule,

  /// Optional. `PromoteReleaseRule` will automatically promote a release from the current target to a specified target.
  required final pulumi.Input<PromoteReleaseRuleResponse> promoteReleaseRule,

  /// Optional. The `RepairRolloutRule` will automatically repair a failed rollout.
  required final pulumi.Input<RepairRolloutRuleResponse> repairRolloutRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advanceRolloutRule':
          pulumi.Input.mapInputValue<
            AdvanceRolloutRuleResponse,
            Map<String, dynamic>
          >(advanceRolloutRule, (value) => value.toMap()),
      'promoteReleaseRule':
          pulumi.Input.mapInputValue<
            PromoteReleaseRuleResponse,
            Map<String, dynamic>
          >(promoteReleaseRule, (value) => value.toMap()),
      'repairRolloutRule':
          pulumi.Input.mapInputValue<
            RepairRolloutRuleResponse,
            Map<String, dynamic>
          >(repairRolloutRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advanceRolloutRule: pulumi.decodeObjectInput(
        map['advanceRolloutRule'],
        AdvanceRolloutRuleResponse.fromMap,
      ),
      promoteReleaseRule: pulumi.decodeObjectInput(
        map['promoteReleaseRule'],
        PromoteReleaseRuleResponse.fromMap,
      ),
      repairRolloutRule: pulumi.decodeObjectInput(
        map['repairRolloutRule'],
        RepairRolloutRuleResponse.fromMap,
      ),
    );
  }
}
