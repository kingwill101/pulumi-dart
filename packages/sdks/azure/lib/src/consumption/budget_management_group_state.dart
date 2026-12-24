// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_management_group_filter.dart';
import 'budget_management_group_notification.dart';
import 'budget_management_group_time_period.dart';

/// Input properties used for looking up and filtering BudgetManagementGroup resources.
class const BudgetManagementGroupState({
  /// The total amount of cost to track with the budget.
  final pulumi.Input<double?>? amount,

  /// (Optional) The ETag of the Management Group Consumption Budget.
  final pulumi.Input<String?>? etag,

  /// A `filter` block as defined below.
  final pulumi.Input<BudgetManagementGroupFilter?>? filter,

  /// The ID of the Management Group. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? managementGroupId,

  /// The name which should be used for this Management Group Consumption Budget. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// One or more `notification` blocks as defined below.
  final pulumi.Input<List<BudgetManagementGroupNotification>?>? notifications,

  /// The time covered by a budget. Tracking of the amount will be reset based on the time grain. Must be one of `BillingAnnual`, `BillingMonth`, `BillingQuarter`, `Annually`, `Monthly` and `Quarterly`. Defaults to `Monthly`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? timeGrain,

  /// A `timePeriod` block as defined below.
  final pulumi.Input<BudgetManagementGroupTimePeriod?>? timePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': ?amount,
      'etag': ?etag,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetManagementGroupFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'managementGroupId': ?managementGroupId,
      'name': ?name,
      'notifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetManagementGroupNotification>,
            List<Map<String, dynamic>>
          >(
            notifications,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetManagementGroupNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeGrain': ?timeGrain,
      'timePeriod':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetManagementGroupTimePeriod,
            Map<String, dynamic>
          >(timePeriod, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeOptionalInput(map['amount'], pulumi.decodeNumber),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      filter: pulumi.decodeOptionalObjectInput(
        map['filter'],
        BudgetManagementGroupFilter.fromMap,
      ),
      managementGroupId: pulumi.decodeOptionalInput(
        map['managementGroupId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeOptionalInput(
        map['notifications'],
        (value) => pulumi.decodeObjectList(
          value,
          BudgetManagementGroupNotification.fromMap,
        ),
      ),
      timeGrain: pulumi.decodeOptionalInput(
        map['timeGrain'],
        pulumi.decodeString,
      ),
      timePeriod: pulumi.decodeOptionalObjectInput(
        map['timePeriod'],
        BudgetManagementGroupTimePeriod.fromMap,
      ),
    );
  }
}
