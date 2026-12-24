// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_billing_budgets_v1_budget_amount_response.dart';
import 'google_cloud_billing_budgets_v1_filter_response.dart';
import 'google_cloud_billing_budgets_v1_notifications_rule_response.dart';
import 'google_cloud_billing_budgets_v1_threshold_rule_response.dart';

/// Result data returned by getBudget.
class const GetBudgetResult({
  /// Budgeted amount.
  final GoogleCloudBillingBudgetsV1BudgetAmountResponse? amount,

  /// Optional. Filters that define which resources are used to compute the actual spend against the budget amount, such as projects, services, and the budget's time period, as well as other filters.
  final GoogleCloudBillingBudgetsV1FilterResponse? budgetFilter,

  /// User data for display name in UI. The name must be less than or equal to 60 characters.
  final String? displayName,

  /// Optional. Etag to validate that the object is unchanged for a read-modify-write operation. An empty etag causes an update to overwrite other changes.
  final String? etag,

  /// Resource name of the budget. The resource name implies the scope of a budget. Values are of the form `billingAccounts/{billingAccountId}/budgets/{budgetId}`.
  final String? name,

  /// Optional. Rules to apply to notifications sent based on budget spend and thresholds.
  final GoogleCloudBillingBudgetsV1NotificationsRuleResponse? notificationsRule,
  final String? ownershipScope,

  /// Optional. Rules that trigger alerts (notifications of thresholds being crossed) when spend exceeds the specified percentages of the budget. Optional for `pubsubTopic` notifications. Required if using email notifications.
  final List<GoogleCloudBillingBudgetsV1ThresholdRuleResponse>? thresholdRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': ?amount?.toMap(),
      'budgetFilter': ?budgetFilter?.toMap(),
      'displayName': ?displayName,
      'etag': ?etag,
      'name': ?name,
      'notificationsRule': ?notificationsRule?.toMap(),
      'ownershipScope': ?ownershipScope,
      'thresholdRules': ?switch (thresholdRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudBillingBudgetsV1ThresholdRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeNullableObject(
        map['amount'],
        GoogleCloudBillingBudgetsV1BudgetAmountResponse.fromMap,
      ),
      budgetFilter: pulumi.decodeNullableObject(
        map['budgetFilter'],
        GoogleCloudBillingBudgetsV1FilterResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      notificationsRule: pulumi.decodeNullableObject(
        map['notificationsRule'],
        GoogleCloudBillingBudgetsV1NotificationsRuleResponse.fromMap,
      ),
      ownershipScope: pulumi.decodeOptional(
        map['ownershipScope'],
        pulumi.decodeString,
      ),
      thresholdRules: pulumi.decodeOptional(
        map['thresholdRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudBillingBudgetsV1ThresholdRuleResponse.fromMap,
        ),
      ),
    );
  }
}
