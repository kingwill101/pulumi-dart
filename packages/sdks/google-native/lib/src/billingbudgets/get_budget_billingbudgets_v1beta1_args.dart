// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_billingbudgets_v1beta1_get_budget_billingbudgets_v1beta1_args_doc}
/// Arguments for getBudget.
/// {@endtemplate}
/// {@macro pulumi_billingbudgets_v1beta1_get_budget_billingbudgets_v1beta1_args_doc}
class const GetBudgetBillingbudgetsV1beta1Args({
  required final pulumi.Input<String> billingAccountId,
  required final pulumi.Input<String> budgetId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'budgetId': budgetId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      budgetId: pulumi.decodeInput(map['budgetId'], pulumi.decodeString),
    );
  }
}
