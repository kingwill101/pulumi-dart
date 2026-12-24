// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_resource_group_filter.dart';
import 'budget_resource_group_notification.dart';
import 'budget_resource_group_time_period.dart';

/// {@template pulumi_consumption_budget_resource_group_budget_resource_group_args_doc}
/// The set of arguments for BudgetResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_consumption_budget_resource_group_budget_resource_group_args_doc}
class const BudgetResourceGroupArgs({
  /// The total amount of cost to track with the budget.
  required final pulumi.Input<double> amount,

  /// (Optional) The ETag of the Resource Group Consumption Budget
  final pulumi.Input<String?>? etag,

  /// A `filter` block as defined below.
  final pulumi.Input<BudgetResourceGroupFilter?>? filter,

  /// The name which should be used for this Resource Group Consumption Budget. Changing this forces a new Resource Group Consumption Budget to be created.
  final pulumi.Input<String?>? name,

  /// One or more `notification` blocks as defined below.
  required final pulumi.Input<List<BudgetResourceGroupNotification>>
  notifications,

  /// The ID of the Resource Group to create the consumption budget for in the form of /subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/resourceGroup1. Changing this forces a new Resource Group Consumption Budget to be created.
  required final pulumi.Input<String> resourceGroupId,

  /// The time covered by a budget. Tracking of the amount will be reset based on the time grain. Must be one of `BillingAnnual`, `BillingMonth`, `BillingQuarter`, `Annually`, `Monthly` and `Quarterly`. Defaults to `Monthly`. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? timeGrain,

  /// A `timePeriod` block as defined below.
  required final pulumi.Input<BudgetResourceGroupTimePeriod> timePeriod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': amount,
      'etag': ?etag,
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetResourceGroupFilter,
            Map<String, dynamic>
          >(filter, (value) => value.toMap()),
      'name': ?name,
      'notifications':
          pulumi.Input.mapInputValue<
            List<BudgetResourceGroupNotification>,
            List<Map<String, dynamic>>
          >(
            notifications,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetResourceGroupNotification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupId': resourceGroupId,
      'timeGrain': ?timeGrain,
      'timePeriod':
          pulumi.Input.mapInputValue<
            BudgetResourceGroupTimePeriod,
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
        BudgetResourceGroupFilter.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeInput(
        map['notifications'],
        (value) => pulumi.decodeObjectList(
          value,
          BudgetResourceGroupNotification.fromMap,
        ),
      ),
      resourceGroupId: pulumi.decodeInput(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
      timeGrain: pulumi.decodeOptionalInput(
        map['timeGrain'],
        pulumi.decodeString,
      ),
      timePeriod: pulumi.decodeObjectInput(
        map['timePeriod'],
        BudgetResourceGroupTimePeriod.fromMap,
      ),
    );
  }
}
