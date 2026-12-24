// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_all_updates_rule.dart';
import 'budget_amount.dart';
import 'budget_budget_filter.dart';
import 'budget_threshold_rule.dart';

/// Input properties used for looking up and filtering Budget resources.
class const BudgetState({
  /// Defines notifications that are sent on every update to the
  /// billing account's spend, regardless of the thresholds defined
  /// using threshold rules.
  /// Structure is documented below.
  final pulumi.Input<BudgetAllUpdatesRule?>? allUpdatesRule,

  /// The budgeted amount for each usage period.
  /// Structure is documented below.
  final pulumi.Input<BudgetAmount?>? amount,

  /// ID of the billing account to set a budget on.
  final pulumi.Input<String?>? billingAccount,

  /// Filters that define which resources are used to compute the actual
  /// spend against the budget.
  /// Structure is documented below.
  final pulumi.Input<BudgetBudgetFilter?>? budgetFilter,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// User data for display name in UI. Must be &lt;= 60 chars.
  final pulumi.Input<String?>? displayName,

  /// Resource name of the budget. The resource name
  /// implies the scope of a budget. Values are of the form
  /// billingAccounts/{billingAccountId}/budgets/{budgetId}.
  final pulumi.Input<String?>? name,

  /// The ownership scope of the budget. The ownership scope and users'
  /// IAM permissions determine who has full access to the budget's data.
  /// Possible values are: `OWNERSHIP_SCOPE_UNSPECIFIED`, `ALL_USERS`, `BILLING_ACCOUNT`.
  final pulumi.Input<String?>? ownershipScope,

  /// Rules that trigger alerts (notifications of thresholds being
  /// crossed) when spend exceeds the specified percentages of the
  /// budget.
  /// Structure is documented below.
  final pulumi.Input<List<BudgetThresholdRule>?>? thresholdRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allUpdatesRule':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetAllUpdatesRule,
            Map<String, dynamic>
          >(allUpdatesRule, (value) => value.toMap()),
      'amount':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetAmount,
            Map<String, dynamic>
          >(amount, (value) => value.toMap()),
      'billingAccount': ?billingAccount,
      'budgetFilter':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetBudgetFilter,
            Map<String, dynamic>
          >(budgetFilter, (value) => value.toMap()),
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'name': ?name,
      'ownershipScope': ?ownershipScope,
      'thresholdRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetThresholdRule>,
            List<Map<String, dynamic>>
          >(
            thresholdRules,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetThresholdRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allUpdatesRule: pulumi.decodeOptionalObjectInput(
        map['allUpdatesRule'],
        BudgetAllUpdatesRule.fromMap,
      ),
      amount: pulumi.decodeOptionalObjectInput(
        map['amount'],
        BudgetAmount.fromMap,
      ),
      billingAccount: pulumi.decodeOptionalInput(
        map['billingAccount'],
        pulumi.decodeString,
      ),
      budgetFilter: pulumi.decodeOptionalObjectInput(
        map['budgetFilter'],
        BudgetBudgetFilter.fromMap,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownershipScope: pulumi.decodeOptionalInput(
        map['ownershipScope'],
        pulumi.decodeString,
      ),
      thresholdRules: pulumi.decodeOptionalInput(
        map['thresholdRules'],
        (value) => pulumi.decodeObjectList(value, BudgetThresholdRule.fromMap),
      ),
    );
  }
}
