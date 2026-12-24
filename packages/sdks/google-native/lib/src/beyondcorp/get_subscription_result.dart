// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSubscription.
class const GetSubscriptionResult({
  /// Represents that, if subscription will renew or end when the term ends.
  final bool? autoRenewEnabled,

  /// Create time of the subscription.
  final String? createTime,

  /// End time of the subscription.
  final String? endTime,

  /// Unique resource name of the Subscription. The name is ignored when creating a subscription.
  final String? name,

  /// Optional. Number of seats in the subscription.
  final String? seatCount,

  /// SKU of subscription.
  final String? sku,

  /// Start time of the subscription.
  final String? startTime,

  /// The current state of the subscription.
  final String? state,

  /// Type of subscription.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenewEnabled': ?autoRenewEnabled,
      'createTime': ?createTime,
      'endTime': ?endTime,
      'name': ?name,
      'seatCount': ?seatCount,
      'sku': ?sku,
      'startTime': ?startTime,
      'state': ?state,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRenewEnabled: pulumi.decodeOptional(
        map['autoRenewEnabled'],
        pulumi.decodeBool,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      seatCount: pulumi.decodeOptional(map['seatCount'], pulumi.decodeString),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
