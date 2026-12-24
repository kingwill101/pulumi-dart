// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'subscription_state_override_action.dart';

/// The subscription lifecycle notification specifications.
class const ResourceTypeRegistrationPropertiesSubscriptionLifecycleNotificationSpecifications({
  /// The soft delete TTL.
  final pulumi.Input<String?>? softDeleteTTL,

  /// The subscription state override actions.
  final pulumi.Input<List<SubscriptionStateOverrideAction>?>?
  subscriptionStateOverrideActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'softDeleteTTL': ?softDeleteTTL,
      'subscriptionStateOverrideActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SubscriptionStateOverrideAction>,
            List<Map<String, dynamic>>
          >(
            subscriptionStateOverrideActions,
            (value) =>
                pulumi.Input.encodeList<
                  SubscriptionStateOverrideAction,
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
          SubscriptionStateOverrideAction.fromMap,
        ),
      ),
    );
  }
}
