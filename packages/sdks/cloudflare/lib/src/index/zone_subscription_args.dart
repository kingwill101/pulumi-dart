// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zone_subscription_rate_plan.dart';

/// {@template pulumi_index_zone_subscription_zone_subscription_args_doc}
/// The set of arguments for ZoneSubscription.
/// {@endtemplate}
/// {@macro pulumi_index_zone_subscription_zone_subscription_args_doc}
class const ZoneSubscriptionArgs({
  /// How often the subscription is renewed automatically.
  /// Available values: "weekly", "monthly", "quarterly", "yearly".
  /// Note: Some plans may not support frequency configuration and will return "not-applicable".
  final pulumi.Input<String?>? frequency,

  /// The rate plan applied to the subscription.
  final pulumi.Input<ZoneSubscriptionRatePlan?>? ratePlan,

  /// Identifier
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': ?frequency,
      'ratePlan':
          ?pulumi.Input.mapOptionalInputValue<
            ZoneSubscriptionRatePlan,
            Map<String, dynamic>
          >(ratePlan, (value) => value.toMap()),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      ratePlan: pulumi.decodeOptionalObjectInput(
        map['ratePlan'],
        ZoneSubscriptionRatePlan.fromMap,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
