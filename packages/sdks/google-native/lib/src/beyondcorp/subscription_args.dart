// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_sku.dart';
import 'subscription_type.dart';

/// {@template pulumi_beyondcorp_v1alpha_subscription_args_doc}
/// The set of arguments for Subscription.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_v1alpha_subscription_args_doc}
class const SubscriptionArgs({
  final pulumi.Input<String?>? location,

  /// Unique resource name of the Subscription. The name is ignored when creating a subscription.
  final pulumi.Input<String?>? name,
  required final pulumi.Input<String> organizationId,

  /// Optional. Number of seats in the subscription.
  final pulumi.Input<String?>? seatCount,

  /// SKU of subscription.
  required final pulumi.Input<SubscriptionSku> sku,

  /// Type of subscription.
  required final pulumi.Input<SubscriptionType> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'name': ?name,
      'organizationId': organizationId,
      'seatCount': ?seatCount,
      'sku': pulumi.Input.mapInputValue<SubscriptionSku, String>(
        sku,
        (value) => value.wireValue,
      ),
      'type': pulumi.Input.mapInputValue<SubscriptionType, String>(
        type,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      seatCount: pulumi.decodeOptionalInput(
        map['seatCount'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeEnumInput(map['sku'], SubscriptionSku.fromValue),
      type: pulumi.decodeEnumInput(map['type'], SubscriptionType.fromValue),
    );
  }
}
