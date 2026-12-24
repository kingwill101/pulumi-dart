// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNotification.
class const GetNotificationResult({
  /// An optional list of additional attributes to attach to each Cloud PubSub message published for this notification subscription.
  final Map<String, String>? customAttributes,

  /// HTTP 1.1 Entity tag for this subscription notification.
  final String? etag,

  /// If present, only send notifications about listed event types. If empty, sent notifications for all event types.
  final List<String>? eventTypes,

  /// The kind of item this is. For notifications, this is always storage#notification.
  final String? kind,

  /// If present, only apply this notification configuration to object names that begin with this prefix.
  final String? objectNamePrefix,

  /// The desired content of the Payload.
  final String? payloadFormat,

  /// The canonical URL of this notification.
  final String? selfLink,

  /// The Cloud PubSub topic to which this subscription publishes. Formatted as: '//pubsub.googleapis.com/projects/{project-identifier}/topics/{my-topic}'
  final String? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customAttributes': ?customAttributes,
      'etag': ?etag,
      'eventTypes': ?eventTypes,
      'kind': ?kind,
      'objectNamePrefix': ?objectNamePrefix,
      'payloadFormat': ?payloadFormat,
      'selfLink': ?selfLink,
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customAttributes: pulumi.decodeOptional(
        map['customAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      eventTypes: pulumi.decodeOptional(
        map['eventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      objectNamePrefix: pulumi.decodeOptional(
        map['objectNamePrefix'],
        pulumi.decodeString,
      ),
      payloadFormat: pulumi.decodeOptional(
        map['payloadFormat'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      topic: pulumi.decodeOptional(map['topic'], pulumi.decodeString),
    );
  }
}
