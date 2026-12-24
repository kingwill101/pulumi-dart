// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_transfer_rule_deterministic_transfer.dart';
import 'agent_transfer_rule_disable_planner_transfer.dart';

class const AgentTransferRule({
  /// The resource name of the child agent the rule applies to.
  /// Format: `projects/{project}/locations/{location}/apps/{app}/agents/{agent}`
  required final pulumi.Input<String> childAgent,

  /// Deterministic transfer rule. When the condition evaluates to true, the
  /// transfer occurs.
  /// Structure is documented below.
  final pulumi.Input<AgentTransferRuleDeterministicTransfer?>?
  deterministicTransfer,

  /// The direction of the transfer.
  /// Possible values are: `PARENT_TO_CHILD`, `CHILD_TO_PARENT`.
  required final pulumi.Input<String> direction,

  /// A rule that prevents the planner from transferring to the target agent.
  /// Structure is documented below.
  final pulumi.Input<AgentTransferRuleDisablePlannerTransfer?>?
  disablePlannerTransfer,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'childAgent': childAgent,
      'deterministicTransfer':
          ?pulumi.Input.mapOptionalInputValue<
            AgentTransferRuleDeterministicTransfer,
            Map<String, dynamic>
          >(deterministicTransfer, (value) => value.toMap()),
      'direction': direction,
      'disablePlannerTransfer':
          ?pulumi.Input.mapOptionalInputValue<
            AgentTransferRuleDisablePlannerTransfer,
            Map<String, dynamic>
          >(disablePlannerTransfer, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      childAgent: pulumi.decodeInput(map['childAgent'], pulumi.decodeString),
      deterministicTransfer: pulumi.decodeOptionalObjectInput(
        map['deterministicTransfer'],
        AgentTransferRuleDeterministicTransfer.fromMap,
      ),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      disablePlannerTransfer: pulumi.decodeOptionalObjectInput(
        map['disablePlannerTransfer'],
        AgentTransferRuleDisablePlannerTransfer.fromMap,
      ),
    );
  }
}
