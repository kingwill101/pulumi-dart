// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_filter_response.dart';
import 'budget_time_period_response.dart';
import 'current_spend_response.dart';
import 'forecast_spend_response.dart';
import 'notification_response.dart';
import 'system_data_response.dart';

/// Result data returned by getBudget.
class const GetBudgetResult({
  /// The total amount of cost to track with the budget
  final double? amount,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The category of the budget, whether the budget tracks cost or usage.
  final String? category,

  /// The current amount of cost which is being tracked for a budget.
  final CurrentSpendResponse? currentSpend,

  /// eTag of the resource. To handle concurrent update scenario, this field will be used to determine whether the user is updating the latest version or not.
  final String? eTag,

  /// May be used to filter budgets by user-specified dimensions and/or tags.
  final BudgetFilterResponse? filter,

  /// The forecasted cost which is being tracked for a budget.
  final ForecastSpendResponse? forecastSpend,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The name of the resource
  final String? name,

  /// Dictionary of notifications associated with the budget. Budget can have up to five notifications.
  final Map<String, NotificationResponse>? notifications,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The time covered by a budget. Tracking of the amount will be reset based on the time grain. BillingMonth, BillingQuarter, and BillingAnnual are only supported by WD customers
  final String? timeGrain,

  /// Has start and end date of the budget. The start date must be first of the month and should be less than the end date. Budget start date must be on or after June 1, 2017. Future start date should not be more than twelve months. Past start date should  be selected within the timegrain period. There are no restrictions on the end date.
  final BudgetTimePeriodResponse? timePeriod,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': ?amount,
      'azureApiVersion': ?azureApiVersion,
      'category': ?category,
      'currentSpend': ?currentSpend?.toMap(),
      'eTag': ?eTag,
      'filter': ?filter?.toMap(),
      'forecastSpend': ?forecastSpend?.toMap(),
      'id': ?id,
      'name': ?name,
      'notifications': ?switch (notifications) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            NotificationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'systemData': ?systemData?.toMap(),
      'timeGrain': ?timeGrain,
      'timePeriod': ?timePeriod?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeOptional(map['amount'], pulumi.decodeNumber),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      currentSpend: pulumi.decodeNullableObject(
        map['currentSpend'],
        CurrentSpendResponse.fromMap,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        BudgetFilterResponse.fromMap,
      ),
      forecastSpend: pulumi.decodeNullableObject(
        map['forecastSpend'],
        ForecastSpendResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notifications: pulumi.decodeOptional(
        map['notifications'],
        (value) => pulumi.decodeObjectMap(value, NotificationResponse.fromMap),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      timeGrain: pulumi.decodeOptional(map['timeGrain'], pulumi.decodeString),
      timePeriod: pulumi.decodeNullableObject(
        map['timePeriod'],
        BudgetTimePeriodResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
