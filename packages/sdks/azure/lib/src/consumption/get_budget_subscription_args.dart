// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_consumption_get_budget_subscription_get_budget_subscription_args_doc}
/// Arguments for getBudgetSubscription.
/// {@endtemplate}
/// {@macro pulumi_consumption_get_budget_subscription_get_budget_subscription_args_doc}
class const GetBudgetSubscriptionArgs({
  /// The name of this Consumption Budget.
  required final pulumi.Input<String> name,

  /// The ID of the subscription.
  required final pulumi.Input<String> subscriptionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'subscriptionId': subscriptionId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
    );
  }
}
