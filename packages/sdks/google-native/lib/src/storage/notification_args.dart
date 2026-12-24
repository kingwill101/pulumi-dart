// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storage_v1_notification_args_doc}
/// The set of arguments for Notification.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_notification_args_doc}
class const NotificationArgs({
  required final pulumi.Input<String> bucket,

  /// An optional list of additional attributes to attach to each Cloud PubSub message published for this notification subscription.
  final pulumi.Input<Map<String, String>?>? customAttributes,

  /// HTTP 1.1 Entity tag for this subscription notification.
  final pulumi.Input<String?>? etag,

  /// If present, only send notifications about listed event types. If empty, sent notifications for all event types.
  final pulumi.Input<List<String>?>? eventTypes,

  /// The ID of the notification.
  final pulumi.Input<String?>? id,

  /// The kind of item this is. For notifications, this is always storage#notification.
  final pulumi.Input<String?>? kind,

  /// If present, only apply this notification configuration to object names that begin with this prefix.
  final pulumi.Input<String?>? objectNamePrefix,

  /// The desired content of the Payload.
  final pulumi.Input<String?>? payloadFormat,

  /// The canonical URL of this notification.
  final pulumi.Input<String?>? selfLink,

  /// The Cloud PubSub topic to which this subscription publishes. Formatted as: '//pubsub.googleapis.com/projects/{project-identifier}/topics/{my-topic}'
  final pulumi.Input<String?>? topic,

  /// The project to be billed for this request. Required for Requester Pays buckets.
  final pulumi.Input<String?>? userProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'customAttributes': ?customAttributes,
      'etag': ?etag,
      'eventTypes': ?eventTypes,
      'id': ?id,
      'kind': ?kind,
      'objectNamePrefix': ?objectNamePrefix,
      'payloadFormat': ?payloadFormat,
      'selfLink': ?selfLink,
      'topic': ?topic,
      'userProject': ?userProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      customAttributes: pulumi.decodeOptionalInput(
        map['customAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      eventTypes: pulumi.decodeOptionalInput(
        map['eventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      objectNamePrefix: pulumi.decodeOptionalInput(
        map['objectNamePrefix'],
        pulumi.decodeString,
      ),
      payloadFormat: pulumi.decodeOptionalInput(
        map['payloadFormat'],
        pulumi.decodeString,
      ),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      topic: pulumi.decodeOptionalInput(map['topic'], pulumi.decodeString),
      userProject: pulumi.decodeOptionalInput(
        map['userProject'],
        pulumi.decodeString,
      ),
    );
  }
}
