// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_subscription_rate_plan.dart';

/// Result data returned by getAccountSubscription.
class const GetAccountSubscriptionResult({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final String? accountId,

  /// The monetary unit in which pricing information is displayed.
  final String? currency,

  /// The end of the current period and also when the next billing is due.
  final String? currentPeriodEnd,

  /// When the current billing period started. May match initial*period*start if this is the first period.
  final String? currentPeriodStart,

  /// How often the subscription is renewed automatically.
  /// Available values: "weekly", "monthly", "quarterly", "yearly".
  final String? frequency,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? id,

  /// The price of the subscription that will be billed, in US dollars.
  final double? price,

  /// The rate plan applied to the subscription.
  final GetAccountSubscriptionRatePlan? ratePlan,

  /// The state that the subscription is in.
  /// Available values: "Trial", "Provisioned", "Paid", "AwaitingPayment", "Cancelled", "Failed", "Expired".
  final String? state,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'currency': ?currency,
      'currentPeriodEnd': ?currentPeriodEnd,
      'currentPeriodStart': ?currentPeriodStart,
      'frequency': ?frequency,
      'id': ?id,
      'price': ?price,
      'ratePlan': ?ratePlan?.toMap(),
      'state': ?state,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      currency: pulumi.decodeOptional(map['currency'], pulumi.decodeString),
      currentPeriodEnd: pulumi.decodeOptional(
        map['currentPeriodEnd'],
        pulumi.decodeString,
      ),
      currentPeriodStart: pulumi.decodeOptional(
        map['currentPeriodStart'],
        pulumi.decodeString,
      ),
      frequency: pulumi.decodeOptional(map['frequency'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      price: pulumi.decodeOptional(map['price'], pulumi.decodeNumber),
      ratePlan: pulumi.decodeNullableObject(
        map['ratePlan'],
        GetAccountSubscriptionRatePlan.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
