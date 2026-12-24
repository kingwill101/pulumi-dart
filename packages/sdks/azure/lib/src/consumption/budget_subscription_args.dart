// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_subscription_filter.dart';
import 'budget_subscription_notification.dart';
import 'budget_subscription_time_period.dart';

/// {@template pulumi_consumption_budget_subscription_budget_subscription_args_doc}
/// The set of arguments for BudgetSubscription.
/// {@endtemplate}
/// {@macro pulumi_consumption_budget_subscription_budget_subscription_args_doc}
class const BudgetSubscriptionArgs({
  /// The total amount of cost to track with the budget.
  required final pulumi.Input<double> amount,

  /// (Optional) The ETag of the Subscription Consumption Budget.
  final pulumi.Input<String?>? etag,

  /// A `filter` block as defined below.
  final pulumi.Input<BudgetSubscriptionFilter?>? filter,

  /// The name which should be used for this Subscription Consumption Budget. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `notification` blocks as defined below.
  required final pulumi.Input<List<BudgetSubscriptionNotification>>
  notifications,

  /// The ID of the Subscription for which to create a Consumption Budget. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The `subscriptionId` property can accept a subscription ID e.g. `00000000-0000-0000-0000-000000000000` or the subscription resource ID e.g. `/subscriptions/00000000-0000-0000-0000-000000000000`. In version 3.0 this property will only accept the subscription resource ID.
  required final pulumi.Input<String> subscriptionId,

  /// The time covered by a budget. Tracking of the amount will be reset based on the time grain. Must be one of `BillingAnnual`, `BillingMonth`, `BillingQuarter`, `Annually`, `Monthly` and `Quarterly`. Defaults to `Monthly`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? timeGrain,

  /// A `timePeriod` block as defined below.
  required final pulumi.Input<BudgetSubscriptionTimePeriod> timePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': amount,
      'etag': ?etag,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetSubscriptionFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'name': ?name,
      'notifications':
          pulumi.Input.mapInputValue<
            List<BudgetSubscriptionNotification>,
            List<Map<String, dynamic>>
          >(
            notifications,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetSubscriptionNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subscriptionId': subscriptionId,
      'timeGrain': ?timeGrain,
      'timePeriod':
          pulumi.Input.mapInputValue<
            BudgetSubscriptionTimePeriod,
            Map<String, dynamic>
          >(timePeriod, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeInput(map['amount'], pulumi.decodeNumber),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        BudgetSubscriptionFilter.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeInput(
        map['notifications'],
        (value) => pulumi.decodeObjectList(
          value,
          BudgetSubscriptionNotification.fromMap,
        ),
      ),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      timeGrain: pulumi.decodeOptionalInput(
        map['timeGrain'],
        pulumi.decodeString,
      ),
      timePeriod: pulumi.decodeObjectInput(
        map['timePeriod'],
        BudgetSubscriptionTimePeriod.fromMap,
      ),
    );
  }
}
