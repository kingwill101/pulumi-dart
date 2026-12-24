// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_subscription_identity_response.dart';

/// Information about the delivery for an event subscription with resource identity.
class const DeliveryWithResourceIdentityResponse({
  /// Information about the destination where events have to be delivered for the event subscription.
  /// Uses the managed identity setup on the parent resource (namely, topic or domain) to acquire the authentication tokens being used during delivery.
  final pulumi.Input<dynamic>? destination,

  /// The identity to use when delivering events.
  final pulumi.Input<EventSubscriptionIdentityResponse?>? identity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionIdentityResponse,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        (value) => value,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        EventSubscriptionIdentityResponse.fromMap,
      ),
    );
  }
}
