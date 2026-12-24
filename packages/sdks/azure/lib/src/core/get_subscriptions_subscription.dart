// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSubscriptionsSubscription({
  /// The subscription display name.
  required final pulumi.Input<String> displayName,

  /// The ID of this subscription.
  required final pulumi.Input<String> id,

  /// The subscription location placement ID.
  required final pulumi.Input<String> locationPlacementId,

  /// The subscription quota ID.
  required final pulumi.Input<String> quotaId,

  /// The subscription spending limit.
  required final pulumi.Input<String> spendingLimit,

  /// The subscription state. Possible values are Enabled, Warned, PastDue, Disabled, and Deleted.
  required final pulumi.Input<String> state,

  /// The subscription GUID.
  required final pulumi.Input<String> subscriptionId,

  /// A mapping of tags assigned to the resource.
  required final pulumi.Input<Map<String, String>> tags,

  /// The subscription tenant ID.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': displayName,
      'id': id,
      'locationPlacementId': locationPlacementId,
      'quotaId': quotaId,
      'spendingLimit': spendingLimit,
      'state': state,
      'subscriptionId': subscriptionId,
      'tags': tags,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      locationPlacementId: pulumi.decodeInput(
        map['locationPlacementId'],
        pulumi.decodeString,
      ),
      quotaId: pulumi.decodeInput(map['quotaId'], pulumi.decodeString),
      spendingLimit: pulumi.decodeInput(
        map['spendingLimit'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      subscriptionId: pulumi.decodeInput(
        map['subscriptionId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
