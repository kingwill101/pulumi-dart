// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_subscription_destination.dart';
import 'jms.dart';

/// {@template pulumi_connectors_v1_event_subscription_args_doc}
/// The set of arguments for EventSubscription.
/// {@endtemplate}
/// {@macro pulumi_connectors_v1_event_subscription_args_doc}
class const EventSubscriptionArgs({
  required final pulumi.Input<String> connectionId,

  /// Optional. The destination to hit when we receive an event
  final pulumi.Input<EventSubscriptionDestination?>? destinations,

  /// Required. Identifier to assign to the Event Subscription. Must be unique within scope of the parent resource.
  required final pulumi.Input<String> eventSubscriptionId,

  /// Optional. Event type id of the event of current EventSubscription.
  final pulumi.Input<String?>? eventTypeId,

  /// Optional. JMS is the source for the event listener.
  final pulumi.Input<JMS?>? jms,
  final pulumi.Input<String?>? location,

  /// Resource name of the EventSubscription. Format: projects/{project}/locations/{location}/connections/{connection}/eventSubscriptions/{event_subscription}
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Optional. name of the Subscriber for the current EventSubscription.
  final pulumi.Input<String?>? subscriber,

  /// Optional. Link for Subscriber of the current EventSubscription.
  final pulumi.Input<String?>? subscriberLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionId': connectionId,
      'destinations':
          ?pulumi.Input.mapOptionalInputValue<
            EventSubscriptionDestination,
            Map<String, dynamic>
          >(destinations, (value) => value.toMap()),
      'eventSubscriptionId': eventSubscriptionId,
      'eventTypeId': ?eventTypeId,
      'jms': ?pulumi.Input.mapOptionalInputValue<JMS, Map<String, dynamic>>(
        jms,
        (value) => value.toMap(),
      ),
      'location': ?location,
      'name': ?name,
      'project': ?project,
      'subscriber': ?subscriber,
      'subscriberLink': ?subscriberLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      destinations: pulumi.decodeOptionalObjectInput(
        map['destinations'],
        EventSubscriptionDestination.fromMap,
      ),
      eventSubscriptionId: pulumi.decodeInput(
        map['eventSubscriptionId'],
        pulumi.decodeString,
      ),
      eventTypeId: pulumi.decodeOptionalInput(
        map['eventTypeId'],
        pulumi.decodeString,
      ),
      jms: pulumi.decodeOptionalObjectInput(map['jms'], JMS.fromMap),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      subscriber: pulumi.decodeOptionalInput(
        map['subscriber'],
        pulumi.decodeString,
      ),
      subscriberLink: pulumi.decodeOptionalInput(
        map['subscriberLink'],
        pulumi.decodeString,
      ),
    );
  }
}
