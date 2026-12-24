// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_budget_auto_adjust_data.dart';
import 'get_budget_budget_limit.dart';
import 'get_budget_calculated_spend.dart';
import 'get_budget_cost_filter.dart';
import 'get_budget_cost_type.dart';
import 'get_budget_notification.dart';
import 'get_budget_planned_limit.dart';

/// Result data returned by getBudget.
class const GetBudgetResult({
  final String? accountId,

  /// ARN of the budget.
  final String? arn,

  /// Object that determines the budget amount for an auto-adjusting budget. See `autoAdjustData` Block for details.
  final List<GetBudgetAutoAdjustData>? autoAdjustDatas,

  /// ARN of the billing view.
  final String? billingViewArn,

  /// Whether the budget has been exceeded.
  final bool? budgetExceeded,

  /// Amount of cost, usage, RI utilization, RI coverage, Savings Plans utilization, or Savings Plans coverage tracked by the budget. See `budgetLimit` Block for details.
  final List<GetBudgetBudgetLimit>? budgetLimits,

  /// Whether the budget tracks monetary cost or usage.
  final String? budgetType,

  /// Spend objects associated with the budget. See `calculatedSpend` Block for details.
  final List<GetBudgetCalculatedSpend>? calculatedSpends,

  /// Cost filters applied to the budget. See `costFilter` Block for details.
  final List<GetBudgetCostFilter>? costFilters,

  /// Types of cost included in the budget. See `costTypes` Block for details.
  final List<GetBudgetCostType>? costTypes,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Name of the cost filter.
  final String? name,
  final String? namePrefix,

  /// Notifications associated with the budget. See `notification` Block for details.
  final List<GetBudgetNotification>? notifications,

  /// Budget limits planned for future periods. See `plannedLimit` Block for details.
  final List<GetBudgetPlannedLimit>? plannedLimits,

  /// Map of tags assigned to the resource.
  final Map<String, String>? tags,

  /// End of the time period covered by the budget. Format: `2017-01-01_12:00`.
  final String? timePeriodEnd,

  /// Start of the time period covered by the budget. Format: `2017-01-01_12:00`.
  final String? timePeriodStart,

  /// Length of time until the budget resets the actual and forecasted spend. Valid values: `MONTHLY`, `QUARTERLY`, `ANNUALLY`, and `DAILY`.
  final String? timeUnit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'arn': ?arn,
      'autoAdjustDatas': ?switch (autoAdjustDatas) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBudgetAutoAdjustData,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'billingViewArn': ?billingViewArn,
      'budgetExceeded': ?budgetExceeded,
      'budgetLimits': ?switch (budgetLimits) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBudgetBudgetLimit, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'budgetType': ?budgetType,
      'calculatedSpends': ?switch (calculatedSpends) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBudgetCalculatedSpend,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'costFilters': ?switch (costFilters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBudgetCostFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'costTypes': ?switch (costTypes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBudgetCostType, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'notifications': ?switch (notifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBudgetNotification, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'plannedLimits': ?switch (plannedLimits) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBudgetPlannedLimit, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'timePeriodEnd': ?timePeriodEnd,
      'timePeriodStart': ?timePeriodStart,
      'timeUnit': ?timeUnit,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      autoAdjustDatas: pulumi.decodeOptional(
        map['autoAdjustDatas'],
        (value) =>
            pulumi.decodeObjectList(value, GetBudgetAutoAdjustData.fromMap),
      ),
      billingViewArn: pulumi.decodeOptional(
        map['billingViewArn'],
        pulumi.decodeString,
      ),
      budgetExceeded: pulumi.decodeOptional(
        map['budgetExceeded'],
        pulumi.decodeBool,
      ),
      budgetLimits: pulumi.decodeOptional(
        map['budgetLimits'],
        (value) => pulumi.decodeObjectList(value, GetBudgetBudgetLimit.fromMap),
      ),
      budgetType: pulumi.decodeOptional(map['budgetType'], pulumi.decodeString),
      calculatedSpends: pulumi.decodeOptional(
        map['calculatedSpends'],
        (value) =>
            pulumi.decodeObjectList(value, GetBudgetCalculatedSpend.fromMap),
      ),
      costFilters: pulumi.decodeOptional(
        map['costFilters'],
        (value) => pulumi.decodeObjectList(value, GetBudgetCostFilter.fromMap),
      ),
      costTypes: pulumi.decodeOptional(
        map['costTypes'],
        (value) => pulumi.decodeObjectList(value, GetBudgetCostType.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptional(map['namePrefix'], pulumi.decodeString),
      notifications: pulumi.decodeOptional(
        map['notifications'],
        (value) =>
            pulumi.decodeObjectList(value, GetBudgetNotification.fromMap),
      ),
      plannedLimits: pulumi.decodeOptional(
        map['plannedLimits'],
        (value) =>
            pulumi.decodeObjectList(value, GetBudgetPlannedLimit.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timePeriodEnd: pulumi.decodeOptional(
        map['timePeriodEnd'],
        pulumi.decodeString,
      ),
      timePeriodStart: pulumi.decodeOptional(
        map['timePeriodStart'],
        pulumi.decodeString,
      ),
      timeUnit: pulumi.decodeOptional(map['timeUnit'], pulumi.decodeString),
    );
  }
}
