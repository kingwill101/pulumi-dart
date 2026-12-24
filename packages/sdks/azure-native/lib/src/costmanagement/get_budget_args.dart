// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costmanagement_get_budget_args_doc}
/// Arguments for getBudget.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_get_budget_args_doc}
class const GetBudgetArgs({
  /// Budget Name.
  required final pulumi.Input<String> budgetName,

  /// The scope associated with budget operations.
  ///
  /// Supported scopes for **CategoryType: Cost**
  ///
  /// Azure RBAC Scopes:
  /// - '/subscriptions/{subscriptionId}/' for subscription scope
  /// - '/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}' for resourceGroup scope
  /// - '/providers/Microsoft.Management/managementGroups/{managementGroupId}' for Management Group scope
  ///
  /// EA (Enterprise Agreement) Scopes:
  ///
  /// - '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}' for Billing Account scope
  /// - '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/departments/{departmentId}' for Department scope
  /// - '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/enrollmentAccounts/{enrollmentAccountId}' for EnrollmentAccount scope
  ///
  /// MCA (Modern Customer Agreement) Scopes:
  /// - '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}' for Billing Account scope
  /// - '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/billingProfiles/{billingProfileId}' for billingProfile scope
  /// - '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/billingProfiles/{billingProfileId}/invoiceSections/{invoiceSectionId}' for invoiceSection scope
  /// - '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/customers/{customerId}' for customer scope (CSP only)
  ///
  /// Supported scopes for **CategoryType: ReservationUtilization**
  ///
  /// EA (Enterprise Agreement) Scopes:
  /// - '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}' for Billing Account Scope
  ///
  /// MCA (Modern Customer Agreement) Scopes:
  /// - '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/billingProfiles/{billingProfileId}' for billingProfile scope (non-CSP only)
  /// - '/providers/Microsoft.Billing/billingAccounts/{billingAccountId}/customers/{customerId}' for customer scope (CSP only)
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'budgetName': budgetName, 'scope': scope};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      budgetName: pulumi.decodeInput(map['budgetName'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
