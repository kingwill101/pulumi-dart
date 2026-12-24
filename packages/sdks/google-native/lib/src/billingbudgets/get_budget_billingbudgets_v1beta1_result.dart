// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_billing_budgets_v1beta1_all_updates_rule_response.dart';
import 'google_cloud_billing_budgets_v1beta1_budget_amount_response.dart';
import 'google_cloud_billing_budgets_v1beta1_filter_response.dart';
import 'google_cloud_billing_budgets_v1beta1_threshold_rule_response.dart';

/// Result data returned by getBudget.
class const GetBudgetBillingbudgetsV1beta1Result({
  /// Optional. Rules to apply to notifications sent based on budget spend and thresholds.
  final GoogleCloudBillingBudgetsV1beta1AllUpdatesRuleResponse? allUpdatesRule,

  /// Budgeted amount.
  final GoogleCloudBillingBudgetsV1beta1BudgetAmountResponse? amount,

  /// Optional. Filters that define which resources are used to compute the actual spend against the budget amount, such as projects, services, and the budget's time period, as well as other filters.
  final GoogleCloudBillingBudgetsV1beta1FilterResponse? budgetFilter,

  /// User data for display name in UI. Validation: &lt;= 60 chars.
  final String? displayName,

  /// Optional. Etag to validate that the object is unchanged for a read-modify-write operation. An empty etag will cause an update to overwrite other changes.
  final String? etag,

  /// Resource name of the budget. The resource name implies the scope of a budget. Values are of the form `billingAccounts/{billingAccountId}/budgets/{budgetId}`.
  final String? name,
  final String? ownershipScope,

  /// Optional. Rules that trigger alerts (notifications of thresholds being crossed) when spend exceeds the specified percentages of the budget. Optional for `pubsubTopic` notifications. Required if using email notifications.
  final List<GoogleCloudBillingBudgetsV1beta1ThresholdRuleResponse>?
  thresholdRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allUpdatesRule': ?allUpdatesRule?.toMap(),
      'amount': ?amount?.toMap(),
      'budgetFilter': ?budgetFilter?.toMap(),
      'displayName': ?displayName,
      'etag': ?etag,
      'name': ?name,
      'ownershipScope': ?ownershipScope,
      'thresholdRules': ?switch (thresholdRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GoogleCloudBillingBudgetsV1beta1ThresholdRuleResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allUpdatesRule: pulumi.decodeNullableObject(
        map['allUpdatesRule'],
        GoogleCloudBillingBudgetsV1beta1AllUpdatesRuleResponse.fromMap,
      ),
      amount: pulumi.decodeNullableObject(
        map['amount'],
        GoogleCloudBillingBudgetsV1beta1BudgetAmountResponse.fromMap,
      ),
      budgetFilter: pulumi.decodeNullableObject(
        map['budgetFilter'],
        GoogleCloudBillingBudgetsV1beta1FilterResponse.fromMap,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownershipScope: pulumi.decodeOptional(
        map['ownershipScope'],
        pulumi.decodeString,
      ),
      thresholdRules: pulumi.decodeOptional(
        map['thresholdRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudBillingBudgetsV1beta1ThresholdRuleResponse.fromMap,
        ),
      ),
    );
  }
}
