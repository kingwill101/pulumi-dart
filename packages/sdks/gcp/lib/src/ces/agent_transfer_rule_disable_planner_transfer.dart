// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agent_transfer_rule_disable_planner_transfer_expression_condition.dart';

class const AgentTransferRuleDisablePlannerTransfer({
  /// If the condition evaluates to true, planner will not be allowed to
  /// transfer to the target agent.
  /// Structure is documented below.
  required final pulumi.Input<
    AgentTransferRuleDisablePlannerTransferExpressionCondition
  >
  expressionCondition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressionCondition':
          pulumi.Input.mapInputValue<
            AgentTransferRuleDisablePlannerTransferExpressionCondition,
            Map<String, dynamic>
          >(expressionCondition, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressionCondition: pulumi.decodeObjectInput(
        map['expressionCondition'],
        AgentTransferRuleDisablePlannerTransferExpressionCondition.fromMap,
      ),
    );
  }
}
