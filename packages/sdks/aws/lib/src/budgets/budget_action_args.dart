// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_action_action_threshold.dart';
import 'budget_action_definition.dart';
import 'budget_action_subscriber.dart';

/// {@template pulumi_budgets_budget_action_budget_action_args_doc}
/// The set of arguments for BudgetAction.
/// {@endtemplate}
/// {@macro pulumi_budgets_budget_action_budget_action_args_doc}
class const BudgetActionArgs({
  /// ID of the target account for the budget. Uses the current user's account ID by default if omitted.
  final pulumi.Input<String?>? accountId,

  /// Trigger threshold of the action. See `actionThreshold` Block.
  required final pulumi.Input<BudgetActionActionThreshold> actionThreshold,

  /// Type of action. This defines the type of tasks that can be carried out by this action. This field also determines the format for definition. Valid values are `APPLY_IAM_POLICY`, `APPLY_SCP_POLICY`, and `RUN_SSM_DOCUMENTS`.
  required final pulumi.Input<String> actionType,

  /// Whether the action needs manual or automatic approval. Valid values are `AUTOMATIC` and `MANUAL`.
  required final pulumi.Input<String> approvalModel,

  /// Name of a budget.
  required final pulumi.Input<String> budgetName,

  /// Type-specific parameters. See `definition` Block.
  required final pulumi.Input<BudgetActionDefinition> definition,

  /// Role passed for action execution and reversion. Roles and actions must be in the same account.
  required final pulumi.Input<String> executionRoleArn,

  /// Type of a notification. Valid values are `ACTUAL` or `FORECASTED`.
  required final pulumi.Input<String> notificationType,

  /// Set of subscribers. See `subscriber` Block.
  required final pulumi.Input<List<BudgetActionSubscriber>> subscribers,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'actionThreshold':
          pulumi.Input.mapInputValue<
            BudgetActionActionThreshold,
            Map<String, dynamic>
          >(actionThreshold, (value) => value.toMap()),
      'actionType': actionType,
      'approvalModel': approvalModel,
      'budgetName': budgetName,
      'definition':
          pulumi.Input.mapInputValue<
            BudgetActionDefinition,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'executionRoleArn': executionRoleArn,
      'notificationType': notificationType,
      'subscribers':
          pulumi.Input.mapInputValue<
            List<BudgetActionSubscriber>,
            List<Map<String, dynamic>>
          >(
            subscribers,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetActionSubscriber,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      actionThreshold: pulumi.decodeObjectInput(
        map['actionThreshold'],
        BudgetActionActionThreshold.fromMap,
      ),
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
      approvalModel: pulumi.decodeInput(
        map['approvalModel'],
        pulumi.decodeString,
      ),
      budgetName: pulumi.decodeInput(map['budgetName'], pulumi.decodeString),
      definition: pulumi.decodeObjectInput(
        map['definition'],
        BudgetActionDefinition.fromMap,
      ),
      executionRoleArn: pulumi.decodeInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      notificationType: pulumi.decodeInput(
        map['notificationType'],
        pulumi.decodeString,
      ),
      subscribers: pulumi.decodeInput(
        map['subscribers'],
        (value) =>
            pulumi.decodeObjectList(value, BudgetActionSubscriber.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
