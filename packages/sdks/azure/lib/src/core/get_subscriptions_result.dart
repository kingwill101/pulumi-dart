// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_subscriptions_subscription.dart';

/// Result data returned by getSubscriptions.
class const GetSubscriptionsResult({
  final String? displayNameContains,
  final String? displayNamePrefix,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// One or more `subscription` blocks as defined below.
  final List<GetSubscriptionsSubscription>? subscriptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayNameContains': ?displayNameContains,
      'displayNamePrefix': ?displayNamePrefix,
      'id': ?id,
      'subscriptions': ?switch (subscriptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSubscriptionsSubscription,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayNameContains: pulumi.decodeOptional(
        map['displayNameContains'],
        pulumi.decodeString,
      ),
      displayNamePrefix: pulumi.decodeOptional(
        map['displayNamePrefix'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      subscriptions: pulumi.decodeOptional(
        map['subscriptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSubscriptionsSubscription.fromMap,
        ),
      ),
    );
  }
}
