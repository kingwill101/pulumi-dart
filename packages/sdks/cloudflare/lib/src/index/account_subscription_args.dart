// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_subscription_rate_plan.dart';

/// {@template pulumi_index_account_subscription_account_subscription_args_doc}
/// The set of arguments for AccountSubscription.
/// {@endtemplate}
/// {@macro pulumi_index_account_subscription_account_subscription_args_doc}
class const AccountSubscriptionArgs({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// How often the subscription is renewed automatically.
  /// Available values: "weekly", "monthly", "quarterly", "yearly".
  final pulumi.Input<String?>? frequency,

  /// The rate plan applied to the subscription.
  final pulumi.Input<AccountSubscriptionRatePlan?>? ratePlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'frequency': ?frequency,
      'ratePlan':
          ?pulumi.Input.mapOptionalInputValue<
            AccountSubscriptionRatePlan,
            Map<String, dynamic>
          >(ratePlan, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      ratePlan: pulumi.decodeOptionalObjectInput(
        map['ratePlan'],
        AccountSubscriptionRatePlan.fromMap,
      ),
    );
  }
}
