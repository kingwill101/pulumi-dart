// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_filter_response.dart';
import 'budget_time_period_response.dart';
import 'current_spend_response.dart';
import 'forecast_spend_response.dart';
import 'notification_response.dart';

/// Result data returned by getBudget.
class const GetBudgetResult({
  /// The total amount of cost to track with the budget.
  ///
  /// Supported for CategoryType(s): Cost.
  ///
  /// Required for CategoryType(s): Cost.
  final double? amount,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The category of the budget.
  /// - 'Cost' defines a Budget.
  /// - 'ReservationUtilization' defines a Reservation Utilization Alert Rule.
  final String? category,

  /// The current amount of cost which is being tracked for a budget.
  ///
  /// Supported for CategoryType(s): Cost.
  final CurrentSpendResponse? currentSpend,

  /// eTag of the resource. To handle concurrent update scenario, this field will be used to determine whether the user is updating the latest version or not.
  final String? eTag,

  /// May be used to filter budgets by user-specified dimensions and/or tags.
  ///
  /// Supported for CategoryType(s): Cost, ReservationUtilization.
  final BudgetFilterResponse? filter,

  /// The forecasted cost which is being tracked for a budget.
  ///
  /// Supported for CategoryType(s): Cost.
  final ForecastSpendResponse? forecastSpend,

  /// Resource Id.
  final String? id,

  /// Resource name.
  final String? name,

  /// Dictionary of notifications associated with the budget.
  ///
  /// Supported for CategoryType(s): Cost, ReservationUtilization.
  ///
  /// - Constraints for **CategoryType: Cost** - Budget can have up to 5 notifications with thresholdType: Actual and 5 notifications with thresholdType: Forecasted.
  /// - Constraints for **CategoryType: ReservationUtilization** - Only one notification allowed. thresholdType is not applicable.
  final Map<String, NotificationResponse>? notifications,

  /// The time covered by a budget. Tracking of the amount will be reset based on the time grain.
  ///
  /// Supported for CategoryType(s): Cost, ReservationUtilization.
  ///
  /// Supported timeGrainTypes for **CategoryType: Cost**
  ///
  /// - Monthly
  /// - Quarterly
  /// - Annually
  /// - BillingMonth*
  /// - BillingQuarter*
  /// - BillingAnnual*
  ///
  /// *only supported for Web Direct customers.
  ///
  /// Supported timeGrainTypes for **CategoryType: ReservationUtilization**
  /// - Last7Days
  /// - Last30Days
  ///
  /// Required for CategoryType(s): Cost, ReservationUtilization.
  final String? timeGrain,

  /// The time period that defines the active period of the budget. The budget will evaluate data on or after the startDate and will expire on the endDate.
  ///
  /// Supported for CategoryType(s): Cost, ReservationUtilization.
  ///
  /// Required for CategoryType(s): Cost, ReservationUtilization.
  final BudgetTimePeriodResponse? timePeriod,

  /// Resource type.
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
      timeGrain: pulumi.decodeOptional(map['timeGrain'], pulumi.decodeString),
      timePeriod: pulumi.decodeNullableObject(
        map['timePeriod'],
        BudgetTimePeriodResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
