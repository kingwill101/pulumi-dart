// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_state_override_action_response.dart';

/// The subscription lifecycle notification specifications.
class const ResourceTypeRegistrationPropertiesSubscriptionLifecycleNotificationSpecificationsResponse({
  /// The soft delete TTL.
  final pulumi.Input<String?>? softDeleteTTL,

  /// The subscription state override actions.
  final pulumi.Input<List<SubscriptionStateOverrideActionResponse>?>?
  subscriptionStateOverrideActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'softDeleteTTL': ?softDeleteTTL,
      'subscriptionStateOverrideActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionStateOverrideActionResponse>,
            List<Map<String, dynamic>>
          >(
            subscriptionStateOverrideActions,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionStateOverrideActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      softDeleteTTL: pulumi.decodeOptionalInput(
        map['softDeleteTTL'],
        pulumi.decodeString,
      ),
      subscriptionStateOverrideActions: pulumi.decodeOptionalInput(
        map['subscriptionStateOverrideActions'],
        (value) => pulumi.decodeObjectList(
          value,
          SubscriptionStateOverrideActionResponse.fromMap,
        ),
      ),
    );
  }
}
