// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_subscription_destination_response.dart';
import 'event_subscription_status_response.dart';
import 'jmsresponse.dart';

/// Result data returned by getEventSubscription.
class const GetEventSubscriptionResult({
  /// Created time.
  final String? createTime,

  /// Optional. The destination to hit when we receive an event
  final EventSubscriptionDestinationResponse? destinations,

  /// Optional. Event type id of the event of current EventSubscription.
  final String? eventTypeId,

  /// Optional. JMS is the source for the event listener.
  final JMSResponse? jms,

  /// Resource name of the EventSubscription. Format: projects/{project}/locations/{location}/connections/{connection}/eventSubscriptions/{event_subscription}
  final String? name,

  /// Optional. Status indicates the status of the event subscription resource
  final EventSubscriptionStatusResponse? status,

  /// Optional. name of the Subscriber for the current EventSubscription.
  final String? subscriber,

  /// Optional. Link for Subscriber of the current EventSubscription.
  final String? subscriberLink,

  /// Updated time.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'destinations': ?destinations?.toMap(),
      'eventTypeId': ?eventTypeId,
      'jms': ?jms?.toMap(),
      'name': ?name,
      'status': ?status?.toMap(),
      'subscriber': ?subscriber,
      'subscriberLink': ?subscriberLink,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      destinations: pulumi.decodeNullableObject(
        map['destinations'],
        EventSubscriptionDestinationResponse.fromMap,
      ),
      eventTypeId: pulumi.decodeOptional(
        map['eventTypeId'],
        pulumi.decodeString,
      ),
      jms: pulumi.decodeNullableObject(map['jms'], JMSResponse.fromMap),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      status: pulumi.decodeNullableObject(
        map['status'],
        EventSubscriptionStatusResponse.fromMap,
      ),
      subscriber: pulumi.decodeOptional(map['subscriber'], pulumi.decodeString),
      subscriberLink: pulumi.decodeOptional(
        map['subscriberLink'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
