// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_budget_resource_group_filter.dart';
import 'get_budget_resource_group_notification.dart';
import 'get_budget_resource_group_time_period.dart';

/// Result data returned by getBudgetResourceGroup.
class const GetBudgetResourceGroupResult({
  /// The total amount of cost to track with the budget.
  final double? amount,

  /// A `filter` block as defined below.
  final List<GetBudgetResourceGroupFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The name of the tag used for the filter.
  final String? name,

  /// A `notification` block as defined below.
  final List<GetBudgetResourceGroupNotification>? notifications,
  final String? resourceGroupId,

  /// The time covered by a budget.
  final String? timeGrain,

  /// A `timePeriod` block as defined below.
  final List<GetBudgetResourceGroupTimePeriod>? timePeriods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': ?amount,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBudgetResourceGroupFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'notifications': ?switch (notifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBudgetResourceGroupNotification,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupId': ?resourceGroupId,
      'timeGrain': ?timeGrain,
      'timePeriods': ?switch (timePeriods) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBudgetResourceGroupTimePeriod,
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
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetResourceGroupFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeOptional(
        map['notifications'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetResourceGroupNotification.fromMap,
        ),
      ),
      resourceGroupId: pulumi.decodeOptional(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
      timeGrain: pulumi.decodeOptional(map['timeGrain'], pulumi.decodeString),
      timePeriods: pulumi.decodeOptional(
        map['timePeriods'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBudgetResourceGroupTimePeriod.fromMap,
        ),
      ),
    );
  }
}
