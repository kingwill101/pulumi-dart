// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_action_action_threshold.dart';
import 'budget_action_definition.dart';
import 'budget_action_subscriber.dart';

/// Input properties used for looking up and filtering BudgetAction resources.
class const BudgetActionState({
  /// ID of the target account for the budget. Uses the current user's account ID by default if omitted.
  final pulumi.Input<String?>? accountId,

  /// ID of the budget action.
  final pulumi.Input<String?>? actionId,

  /// Trigger threshold of the action. See `actionThreshold` Block.
  final pulumi.Input<BudgetActionActionThreshold?>? actionThreshold,

  /// Type of action. This defines the type of tasks that can be carried out by this action. This field also determines the format for definition. Valid values are `APPLY_IAM_POLICY`, `APPLY_SCP_POLICY`, and `RUN_SSM_DOCUMENTS`.
  final pulumi.Input<String?>? actionType,

  /// Whether the action needs manual or automatic approval. Valid values are `AUTOMATIC` and `MANUAL`.
  final pulumi.Input<String?>? approvalModel,

  /// ARN of the budget action.
  final pulumi.Input<String?>? arn,

  /// Name of a budget.
  final pulumi.Input<String?>? budgetName,

  /// Type-specific parameters. See `definition` Block.
  final pulumi.Input<BudgetActionDefinition?>? definition,

  /// Role passed for action execution and reversion. Roles and actions must be in the same account.
  final pulumi.Input<String?>? executionRoleArn,

  /// Type of a notification. Valid values are `ACTUAL` or `FORECASTED`.
  final pulumi.Input<String?>? notificationType,

  /// Status of the budget action.
  final pulumi.Input<String?>? status,

  /// Set of subscribers. See `subscriber` Block.
  final pulumi.Input<List<BudgetActionSubscriber>?>? subscribers,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'actionId': ?actionId,
      'actionThreshold':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetActionActionThreshold,
            Map<String, dynamic>
          >(actionThreshold, (value) => value.toMap()),
      'actionType': ?actionType,
      'approvalModel': ?approvalModel,
      'arn': ?arn,
      'budgetName': ?budgetName,
      'definition':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetActionDefinition,
            Map<String, dynamic>
          >(definition, (value) => value.toMap()),
      'executionRoleArn': ?executionRoleArn,
      'notificationType': ?notificationType,
      'status': ?status,
      'subscribers':
          ?pulumi.Input.mapOptionalInputValue<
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
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      actionId: pulumi.decodeOptionalInput(
        map['actionId'],
        pulumi.decodeString,
      ),
      actionThreshold: pulumi.decodeOptionalObjectInput(
        map['actionThreshold'],
        BudgetActionActionThreshold.fromMap,
      ),
      actionType: pulumi.decodeOptionalInput(
        map['actionType'],
        pulumi.decodeString,
      ),
      approvalModel: pulumi.decodeOptionalInput(
        map['approvalModel'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      budgetName: pulumi.decodeOptionalInput(
        map['budgetName'],
        pulumi.decodeString,
      ),
      definition: pulumi.decodeOptionalObjectInput(
        map['definition'],
        BudgetActionDefinition.fromMap,
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      notificationType: pulumi.decodeOptionalInput(
        map['notificationType'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subscribers: pulumi.decodeOptionalInput(
        map['subscribers'],
        (value) =>
            pulumi.decodeObjectList(value, BudgetActionSubscriber.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
