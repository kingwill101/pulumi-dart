// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_ownership_scope.dart';
import 'google_cloud_billing_budgets_v1_budget_amount.dart';
import 'google_cloud_billing_budgets_v1_filter.dart';
import 'google_cloud_billing_budgets_v1_notifications_rule.dart';
import 'google_cloud_billing_budgets_v1_threshold_rule.dart';

/// {@template pulumi_billingbudgets_v1_budget_args_doc}
/// The set of arguments for Budget.
/// {@endtemplate}
/// {@macro pulumi_billingbudgets_v1_budget_args_doc}
class const BudgetArgs({
  /// Budgeted amount.
  required final pulumi.Input<GoogleCloudBillingBudgetsV1BudgetAmount> amount,
  required final pulumi.Input<String> billingAccountId,

  /// Optional. Filters that define which resources are used to compute the actual spend against the budget amount, such as projects, services, and the budget's time period, as well as other filters.
  final pulumi.Input<GoogleCloudBillingBudgetsV1Filter?>? budgetFilter,

  /// User data for display name in UI. The name must be less than or equal to 60 characters.
  final pulumi.Input<String?>? displayName,

  /// Optional. Etag to validate that the object is unchanged for a read-modify-write operation. An empty etag causes an update to overwrite other changes.
  final pulumi.Input<String?>? etag,

  /// Optional. Rules to apply to notifications sent based on budget spend and thresholds.
  final pulumi.Input<GoogleCloudBillingBudgetsV1NotificationsRule?>?
  notificationsRule,
  final pulumi.Input<BudgetOwnershipScope?>? ownershipScope,

  /// Optional. Rules that trigger alerts (notifications of thresholds being crossed) when spend exceeds the specified percentages of the budget. Optional for `pubsubTopic` notifications. Required if using email notifications.
  final pulumi.Input<List<GoogleCloudBillingBudgetsV1ThresholdRule>?>?
  thresholdRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount':
          pulumi.Input.mapInputValue<
            GoogleCloudBillingBudgetsV1BudgetAmount,
            Map<String, dynamic>
          >(amount, (value) => value.toMap()),
      'billingAccountId': billingAccountId,
      'budgetFilter':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudBillingBudgetsV1Filter,
            Map<String, dynamic>
          >(budgetFilter, (value) => value.toMap()),
      'displayName': ?displayName,
      'etag': ?etag,
      'notificationsRule':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudBillingBudgetsV1NotificationsRule,
            Map<String, dynamic>
          >(notificationsRule, (value) => value.toMap()),
      'ownershipScope':
          ?pulumi.Input.mapOptionalInputValue<BudgetOwnershipScope, String>(
            ownershipScope,
            (value) => value.wireValue,
          ),
      'thresholdRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudBillingBudgetsV1ThresholdRule>,
            List<Map<String, dynamic>>
          >(
            thresholdRules,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudBillingBudgetsV1ThresholdRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeObjectInput(
        map['amount'],
        GoogleCloudBillingBudgetsV1BudgetAmount.fromMap,
      ),
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      budgetFilter: pulumi.decodeOptionalObjectInput(
        map['budgetFilter'],
        GoogleCloudBillingBudgetsV1Filter.fromMap,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      notificationsRule: pulumi.decodeOptionalObjectInput(
        map['notificationsRule'],
        GoogleCloudBillingBudgetsV1NotificationsRule.fromMap,
      ),
      ownershipScope: pulumi.decodeEnumOptionalInput(
        map['ownershipScope'],
        BudgetOwnershipScope.fromValue,
      ),
      thresholdRules: pulumi.decodeOptionalInput(
        map['thresholdRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudBillingBudgetsV1ThresholdRule.fromMap,
        ),
      ),
    );
  }
}
