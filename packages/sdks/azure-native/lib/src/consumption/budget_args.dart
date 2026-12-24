// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_filter.dart';
import 'budget_time_period.dart';
import 'notification.dart';

/// {@template pulumi_consumption_budget_args_doc}
/// The set of arguments for Budget.
/// {@endtemplate}
/// {@macro pulumi_consumption_budget_args_doc}
class const BudgetArgs({
  /// The total amount of cost to track with the budget
  required final pulumi.Input<double> amount,

  /// Budget Name.
  final pulumi.Input<String?>? budgetName,

  /// The category of the budget, whether the budget tracks cost or usage.
  required final pulumi.Input<dynamic> category,

  /// eTag of the resource. To handle concurrent update scenario, this field will be used to determine whether the user is updating the latest version or not.
  final pulumi.Input<String?>? eTag,

  /// May be used to filter budgets by user-specified dimensions and/or tags.
  final pulumi.Input<BudgetFilter?>? filter,

  /// Dictionary of notifications associated with the budget. Budget can have up to five notifications.
  final pulumi.Input<Map<String, Notification>?>? notifications,

  /// The fully qualified Azure Resource manager identifier of the resource.
  required final pulumi.Input<String> scope,

  /// The time covered by a budget. Tracking of the amount will be reset based on the time grain. BillingMonth, BillingQuarter, and BillingAnnual are only supported by WD customers
  required final pulumi.Input<dynamic> timeGrain,

  /// Has start and end date of the budget. The start date must be first of the month and should be less than the end date. Budget start date must be on or after June 1, 2017. Future start date should not be more than twelve months. Past start date should  be selected within the timegrain period. There are no restrictions on the end date.
  required final pulumi.Input<BudgetTimePeriod> timePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': amount,
      'budgetName': ?budgetName,
      'category': category,
      'eTag': ?eTag,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'notifications':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, Notification>,
            Map<String, Map<String, dynamic>>
          >(
            notifications,
            (value) =>
                pulumi.Input.encodeMapValues<
                  Notification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scope': scope,
      'timeGrain': timeGrain,
      'timePeriod':
          pulumi.Input.mapInputValue<BudgetTimePeriod, Map<String, dynamic>>(
            timePeriod,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeInput(map['amount'], pulumi.decodeNumber),
      budgetName: pulumi.decodeOptionalInput(
        map['budgetName'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeInput(map['category'], (value) => value),
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        BudgetFilter.fromMap,
      ),
      notifications: pulumi.decodeOptionalInput(
        map['notifications'],
        (value) => pulumi.decodeObjectMap(value, Notification.fromMap),
      ),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      timeGrain: pulumi.decodeInput(map['timeGrain'], (value) => value),
      timePeriod: pulumi.decodeObjectInput(
        map['timePeriod'],
        BudgetTimePeriod.fromMap,
      ),
    );
  }
}
