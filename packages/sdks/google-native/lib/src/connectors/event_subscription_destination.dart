// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'end_point.dart';
import 'event_subscription_destination_type.dart';

/// Message for EventSubscription Destination to act on receiving an event
class const EventSubscriptionDestination({
  /// OPTION 1: Hit an endpoint when we receive an event.
  final pulumi.Input<EndPoint?>? endpoint,

  /// Service account needed for runtime plane to trigger IP workflow.
  final pulumi.Input<String?>? serviceAccount,

  /// type of the destination
  final pulumi.Input<EventSubscriptionDestinationType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint':
          ?pulumi.Input.mapOptionalInputValue<EndPoint, Map<String, dynamic>>(
            endpoint,
            (value) => value.toMap(),
          ),
      'serviceAccount': ?serviceAccount,
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionDestinationType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptionalObjectInput(
        map['endpoint'],
        EndPoint.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        EventSubscriptionDestinationType.fromValue,
      ),
    );
  }
}
