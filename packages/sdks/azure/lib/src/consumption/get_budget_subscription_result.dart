// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_budget_subscription_filter.dart';
import 'get_budget_subscription_notification.dart';
import 'get_budget_subscription_time_period.dart';

/// Result data returned by getBudgetSubscription.
class const GetBudgetSubscriptionResult({
  /// The total amount of cost to track with the budget.
  final double? amount,

  /// A `filter` block as defined below.
  final List<GetBudgetSubscriptionFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The name of the tag to use for the filter.
  final String? name,

  /// A `notification` block as defined below.
  final List<GetBudgetSubscriptionNotification>? notifications,
  final String? subscriptionId,

  /// The time covered by a budget.
  final String? timeGrain,

  /// A `timePeriod` block as defined below.
  final List<GetBudgetSubscriptionTimePeriod>? timePeriods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': ?amount,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBudgetSubscriptionFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'notifications': ?switch (notifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBudgetSubscriptionNotification,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'subscriptionId': ?subscriptionId,
      'timeGrain': ?timeGrain,
      'timePeriods': ?switch (timePeriods) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBudgetSubscriptionTimePeriod,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeOptional(map['amount'], pulumi.decodeNumber),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetBudgetSubscriptionFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeOptional(
        map['notifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetSubscriptionNotification.fromMap,
        ),
      ),
      subscriptionId: pulumi.decodeOptional(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      timeGrain: pulumi.decodeOptional(map['timeGrain'], pulumi.decodeString),
      timePeriods: pulumi.decodeOptional(
        map['timePeriods'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetSubscriptionTimePeriod.fromMap,
        ),
      ),
    );
  }
}
