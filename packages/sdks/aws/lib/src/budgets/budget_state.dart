// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_auto_adjust_data.dart';
import 'budget_cost_filter.dart';
import 'budget_cost_types.dart';
import 'budget_filter_expression.dart';
import 'budget_notification.dart';
import 'budget_planned_limit.dart';

/// Input properties used for looking up and filtering Budget resources.
class const BudgetState({
  /// ID of the target account for budget. Uses the current user's account ID by default if omitted.
  final pulumi.Input<String?>? accountId,

  /// ARN of the budget.
  final pulumi.Input<String?>? arn,

  /// Object containing AutoAdjustData which determines the budget amount for an auto-adjusting budget.
  final pulumi.Input<BudgetAutoAdjustData?>? autoAdjustData,

  /// ARN of the billing view.
  final pulumi.Input<String?>? billingViewArn,

  /// Whether this budget tracks monetary cost or usage.
  final pulumi.Input<String?>? budgetType,

  /// List of CostFilter name/values pair to apply to budget. Conflicts with `filterExpression`.
  final pulumi.Input<List<BudgetCostFilter>?>? costFilters,

  /// Object containing CostTypes that defines the types of cost included in a budget, such as tax and subscriptions.
  final pulumi.Input<BudgetCostTypes?>? costTypes,

  /// Object containing Filter Expression to apply to budget. Conflicts with `costFilter` and requires `metrics`.
  final pulumi.Input<BudgetFilterExpression?>? filterExpression,

  /// Amount of cost or usage being measured for a budget.
  final pulumi.Input<String?>? limitAmount,

  /// Unit of measurement used for the budget forecast, actual spend, or budget threshold, such as dollars or GB. See [Spend](http://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/data-type-spend.html) documentation.
  final pulumi.Input<String?>? limitUnit,

  /// List containing definition for how the budget data is aggregated. Valid values are `UnblendedCost`, `BlendedCost`, `AmortizedCost`, `NetUnblendedCost`, `NetAmortizedCost`, `UsageQuantity`, `NormalizedUsageAmount`, and `Hours`. Conflicts with `costTypes` and requires `filterExpression`.
  final pulumi.Input<String?>? metrics,

  /// Name of a budget. Unique within accounts.
  final pulumi.Input<String?>? name,

  /// Prefix of the name of a budget. Unique within accounts.
  final pulumi.Input<String?>? namePrefix,

  /// Object containing Budget Notifications. Can be used multiple times to define more than one budget notification.
  final pulumi.Input<List<BudgetNotification>?>? notifications,

  /// Object containing Planned Budget Limits. Can be used multiple times to plan more than one budget limit. See [PlannedBudgetLimits](https://docs.aws.amazon.com/aws-cost-management/latest/APIReference/API_budgets_Budget.html#awscostmanagement-Type-budgets_Budget-PlannedBudgetLimits) documentation.
  final pulumi.Input<List<BudgetPlannedLimit>?>? plannedLimits,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// End of the time period covered by the budget. There are no restrictions on the end date. Format: `2017-01-01_12:00`.
  final pulumi.Input<String?>? timePeriodEnd,

  /// Start of the time period covered by the budget. If you don't specify a start date, AWS defaults to the start of your chosen time period. The start date must come before the end date. Format: `2017-01-01_12:00`.
  final pulumi.Input<String?>? timePeriodStart,

  /// Length of time until a budget resets the actual and forecasted spend. Valid values: `MONTHLY`, `QUARTERLY`, `ANNUALLY`, and `DAILY`.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? timeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'arn': ?arn,
      'autoAdjustData':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetAutoAdjustData,
            Map<String, dynamic>
          >(autoAdjustData, (value) => value.toMap()),
      'billingViewArn': ?billingViewArn,
      'budgetType': ?budgetType,
      'costFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetCostFilter>,
            List<Map<String, dynamic>>
          >(
            costFilters,
            (value) =>
                pulumi.Input.encodeList<BudgetCostFilter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'costTypes':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetCostTypes,
            Map<String, dynamic>
          >(costTypes, (value) => value.toMap()),
      'filterExpression':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpression,
            Map<String, dynamic>
          >(filterExpression, (value) => value.toMap()),
      'limitAmount': ?limitAmount,
      'limitUnit': ?limitUnit,
      'metrics': ?metrics,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'notifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetNotification>,
            List<Map<String, dynamic>>
          >(
            notifications,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'plannedLimits':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetPlannedLimit>,
            List<Map<String, dynamic>>
          >(
            plannedLimits,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetPlannedLimit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timePeriodEnd': ?timePeriodEnd,
      'timePeriodStart': ?timePeriodStart,
      'timeUnit': ?timeUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      autoAdjustData: pulumi.decodeOptionalObjectInput(
        map['autoAdjustData'],
        BudgetAutoAdjustData.fromMap,
      ),
      billingViewArn: pulumi.decodeOptionalInput(
        map['billingViewArn'],
        pulumi.decodeString,
      ),
      budgetType: pulumi.decodeOptionalInput(
        map['budgetType'],
        pulumi.decodeString,
      ),
      costFilters: pulumi.decodeOptionalInput(
        map['costFilters'],
        (value) => pulumi.decodeObjectList(value, BudgetCostFilter.fromMap),
      ),
      costTypes: pulumi.decodeOptionalObjectInput(
        map['costTypes'],
        BudgetCostTypes.fromMap,
      ),
      filterExpression: pulumi.decodeOptionalObjectInput(
        map['filterExpression'],
        BudgetFilterExpression.fromMap,
      ),
      limitAmount: pulumi.decodeOptionalInput(
        map['limitAmount'],
        pulumi.decodeString,
      ),
      limitUnit: pulumi.decodeOptionalInput(
        map['limitUnit'],
        pulumi.decodeString,
      ),
      metrics: pulumi.decodeOptionalInput(map['metrics'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      notifications: pulumi.decodeOptionalInput(
        map['notifications'],
        (value) => pulumi.decodeObjectList(value, BudgetNotification.fromMap),
      ),
      plannedLimits: pulumi.decodeOptionalInput(
        map['plannedLimits'],
        (value) => pulumi.decodeObjectList(value, BudgetPlannedLimit.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timePeriodEnd: pulumi.decodeOptionalInput(
        map['timePeriodEnd'],
        pulumi.decodeString,
      ),
      timePeriodStart: pulumi.decodeOptionalInput(
        map['timePeriodStart'],
        pulumi.decodeString,
      ),
      timeUnit: pulumi.decodeOptionalInput(
        map['timeUnit'],
        pulumi.decodeString,
      ),
    );
  }
}
