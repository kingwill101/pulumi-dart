// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSubscription.
class const GetSubscriptionResult({
  /// Indicates whether tracing is enabled.
  final bool? allowTracing,

  /// The ID of the API assigned to this Subscription.
  final String? apiId,
  final String? apiManagementId,

  /// The display name of this Subscription.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The primary key for this subscription.
  final String? primaryKey,

  /// The ID of the Product assigned to this Subscription.
  final String? productId,

  /// The secondary key for this subscription.
  final String? secondaryKey,

  /// The state of this Subscription.
  final String? state,
  final String? subscriptionId,

  /// The ID of the User assigned to this Subscription.
  final String? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowTracing': ?allowTracing,
      'apiId': ?apiId,
      'apiManagementId': ?apiManagementId,
      'displayName': ?displayName,
      'id': ?id,
      'primaryKey': ?primaryKey,
      'productId': ?productId,
      'secondaryKey': ?secondaryKey,
      'state': ?state,
      'subscriptionId': ?subscriptionId,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowTracing: pulumi.decodeOptional(
        map['allowTracing'],
        pulumi.decodeBool,
      ),
      apiId: pulumi.decodeOptional(map['apiId'], pulumi.decodeString),
      apiManagementId: pulumi.decodeOptional(
        map['apiManagementId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      productId: pulumi.decodeOptional(map['productId'], pulumi.decodeString),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptional(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
    );
  }
}
