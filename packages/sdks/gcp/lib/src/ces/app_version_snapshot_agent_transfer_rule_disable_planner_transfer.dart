// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_version_snapshot_agent_transfer_rule_disable_planner_transfer_expression_condition.dart';

class const AppVersionSnapshotAgentTransferRuleDisablePlannerTransfer({
  /// (Output)
  /// If the condition evaluates to true, planner will not be allowed to
  /// transfer to the target agent.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      AppVersionSnapshotAgentTransferRuleDisablePlannerTransferExpressionCondition
    >?
  >?
  expressionConditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expressionConditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              AppVersionSnapshotAgentTransferRuleDisablePlannerTransferExpressionCondition
            >,
            List<Map<String, dynamic>>
          >(
            expressionConditions,
            (value) =>
                pulumi.Input.encodeList<
                  AppVersionSnapshotAgentTransferRuleDisablePlannerTransferExpressionCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expressionConditions: pulumi.decodeOptionalInput(
        map['expressionConditions'],
        (value) => pulumi.decodeObjectList(
          value,
          AppVersionSnapshotAgentTransferRuleDisablePlannerTransferExpressionCondition
              .fromMap,
        ),
      ),
    );
  }
}
