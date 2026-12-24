// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_subscription_rate_plan.dart';

/// Input properties used for looking up and filtering ZoneSubscription resources.
class const ZoneSubscriptionState({
  /// The monetary unit in which pricing information is displayed.
  final pulumi.Input<String?>? currency,

  /// The end of the current period and also when the next billing is due.
  final pulumi.Input<String?>? currentPeriodEnd,

  /// When the current billing period started. May match initial*period*start if this is the first period.
  final pulumi.Input<String?>? currentPeriodStart,

  /// How often the subscription is renewed automatically.
  /// Available values: "weekly", "monthly", "quarterly", "yearly".
  /// Note: Some plans may not support frequency configuration and will return "not-applicable".
  final pulumi.Input<String?>? frequency,

  /// The price of the subscription that will be billed, in US dollars.
  final pulumi.Input<double?>? price,

  /// The rate plan applied to the subscription.
  final pulumi.Input<ZoneSubscriptionRatePlan?>? ratePlan,

  /// The state that the subscription is in.
  /// Available values: "Trial", "Provisioned", "Paid", "AwaitingPayment", "Cancelled", "Failed", "Expired".
  final pulumi.Input<String?>? state,

  /// Identifier
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currency': ?currency,
      'currentPeriodEnd': ?currentPeriodEnd,
      'currentPeriodStart': ?currentPeriodStart,
      'frequency': ?frequency,
      'price': ?price,
      'ratePlan':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneSubscriptionRatePlan,
            Map<String, dynamic>
          >(ratePlan, (value) => value.toMap()),
      'state': ?state,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        ZoneSubscriptionRatePlan.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
