// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'account_subscription_rate_plan.dart';

/// Input properties used for looking up and filtering AccountSubscription resources.
class const AccountSubscriptionState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// The monetary unit in which pricing information is displayed.
  final pulumi.Input<String?>? currency,

  /// The end of the current period and also when the next billing is due.
  final pulumi.Input<String?>? currentPeriodEnd,

  /// When the current billing period started. May match initial*period*start if this is the first period.
  final pulumi.Input<String?>? currentPeriodStart,

  /// How often the subscription is renewed automatically.
  /// Available values: "weekly", "monthly", "quarterly", "yearly".
  final pulumi.Input<String?>? frequency,

  /// The price of the subscription that will be billed, in US dollars.
  final pulumi.Input<double?>? price,

  /// The rate plan applied to the subscription.
  final pulumi.Input<AccountSubscriptionRatePlan?>? ratePlan,

  /// The state that the subscription is in.
  /// Available values: "Trial", "Provisioned", "Paid", "AwaitingPayment", "Cancelled", "Failed", "Expired".
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'currency': ?currency,
      'currentPeriodEnd': ?currentPeriodEnd,
      'currentPeriodStart': ?currentPeriodStart,
      'frequency': ?frequency,
      'price': ?price,
      'ratePlan':
          ?pulumi.Input.mapOptionalInputValue<
            AccountSubscriptionRatePlan,
            Map<String, dynamic>
          >(ratePlan, (value) => value.toMap()),
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      currency: pulumi.decodeOptionalInput(
        map['currency'],
        pulumi.decodeString,
      ),
      currentPeriodEnd: pulumi.decodeOptionalInput(
        map['currentPeriodEnd'],
        pulumi.decodeString,
      ),
      currentPeriodStart: pulumi.decodeOptionalInput(
        map['currentPeriodStart'],
        pulumi.decodeString,
      ),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      price: pulumi.decodeOptionalInput(map['price'], pulumi.decodeNumber),
      ratePlan: pulumi.decodeOptionalObjectInput(
        map['ratePlan'],
        AccountSubscriptionRatePlan.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
