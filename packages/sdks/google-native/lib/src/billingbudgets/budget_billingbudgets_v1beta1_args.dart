// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_ownership_scope_billingbudgets_v1beta1.dart';
import 'google_cloud_billing_budgets_v1beta1_all_updates_rule.dart';
import 'google_cloud_billing_budgets_v1beta1_budget_amount.dart';
import 'google_cloud_billing_budgets_v1beta1_filter.dart';
import 'google_cloud_billing_budgets_v1beta1_threshold_rule.dart';

/// {@template pulumi_billingbudgets_v1beta1_budget_billingbudgets_v1beta1_args_doc}
/// The set of arguments for Budget.
/// {@endtemplate}
/// {@macro pulumi_billingbudgets_v1beta1_budget_billingbudgets_v1beta1_args_doc}
class const BudgetBillingbudgetsV1beta1Args({
  /// Optional. Rules to apply to notifications sent based on budget spend and thresholds.
  final pulumi.Input<GoogleCloudBillingBudgetsV1beta1AllUpdatesRule?>?
  allUpdatesRule,

  /// Budgeted amount.
  required final pulumi.Input<GoogleCloudBillingBudgetsV1beta1BudgetAmount>
  amount,
  required final pulumi.Input<String> billingAccountId,

  /// Optional. Filters that define which resources are used to compute the actual spend against the budget amount, such as projects, services, and the budget's time period, as well as other filters.
  final pulumi.Input<GoogleCloudBillingBudgetsV1beta1Filter?>? budgetFilter,

  /// User data for display name in UI. Validation: &lt;= 60 chars.
  final pulumi.Input<String?>? displayName,

  /// Optional. Etag to validate that the object is unchanged for a read-modify-write operation. An empty etag will cause an update to overwrite other changes.
  final pulumi.Input<String?>? etag,
  final pulumi.Input<BudgetOwnershipScopeBillingbudgetsV1beta1?>?
  ownershipScope,

  /// Optional. Rules that trigger alerts (notifications of thresholds being crossed) when spend exceeds the specified percentages of the budget. Optional for `pubsubTopic` notifications. Required if using email notifications.
  final pulumi.Input<List<GoogleCloudBillingBudgetsV1beta1ThresholdRule>?>?
  thresholdRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allUpdatesRule':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudBillingBudgetsV1beta1AllUpdatesRule,
            Map<String, dynamic>
          >(allUpdatesRule, (value) => value.toMap()),
      'amount':
          pulumi.Input.mapInputValue<
            GoogleCloudBillingBudgetsV1beta1BudgetAmount,
            Map<String, dynamic>
          >(amount, (value) => value.toMap()),
      'billingAccountId': billingAccountId,
      'budgetFilter':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudBillingBudgetsV1beta1Filter,
            Map<String, dynamic>
          >(budgetFilter, (value) => value.toMap()),
      'displayName': ?displayName,
      'etag': ?etag,
      'ownershipScope':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetOwnershipScopeBillingbudgetsV1beta1,
            String
          >(ownershipScope, (value) => value.wireValue),
      'thresholdRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudBillingBudgetsV1beta1ThresholdRule>,
            List<Map<String, dynamic>>
          >(
            thresholdRules,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudBillingBudgetsV1beta1ThresholdRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allUpdatesRule: pulumi.decodeOptionalObjectInput(
        map['allUpdatesRule'],
        GoogleCloudBillingBudgetsV1beta1AllUpdatesRule.fromMap,
      ),
      amount: pulumi.decodeObjectInput(
        map['amount'],
        GoogleCloudBillingBudgetsV1beta1BudgetAmount.fromMap,
      ),
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      budgetFilter: pulumi.decodeOptionalObjectInput(
        map['budgetFilter'],
        GoogleCloudBillingBudgetsV1beta1Filter.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      ownershipScope: pulumi.decodeEnumOptionalInput(
        map['ownershipScope'],
        BudgetOwnershipScopeBillingbudgetsV1beta1.fromValue,
      ),
      thresholdRules: pulumi.decodeOptionalInput(
        map['thresholdRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudBillingBudgetsV1beta1ThresholdRule.fromMap,
        ),
      ),
    );
  }
}
