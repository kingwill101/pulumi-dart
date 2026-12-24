// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSubscription.
class const GetSubscriptionResult({
  /// The subscription display name.
  final String? displayName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The subscription location placement ID.
  final String? locationPlacementId,

  /// The subscription quota ID.
  final String? quotaId,

  /// The subscription spending limit.
  final String? spendingLimit,

  /// The subscription state. Possible values are Enabled, Warned, PastDue, Disabled, and Deleted.
  final String? state,

  /// The subscription GUID.
  final String? subscriptionId,

  /// A mapping of tags assigned to the Subscription.
  final Map<String, String>? tags,

  /// The subscription tenant ID.
  final String? tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'id': ?id,
      'locationPlacementId': ?locationPlacementId,
      'quotaId': ?quotaId,
      'spendingLimit': ?spendingLimit,
      'state': ?state,
      'subscriptionId': ?subscriptionId,
      'tags': ?tags,
      'tenantId': ?tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      locationPlacementId: pulumi.decodeOptional(
        map['locationPlacementId'],
        pulumi.decodeString,
      ),
      quotaId: pulumi.decodeOptional(map['quotaId'], pulumi.decodeString),
      spendingLimit: pulumi.decodeOptional(
        map['spendingLimit'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      subscriptionId: pulumi.decodeOptional(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
    );
  }
}
