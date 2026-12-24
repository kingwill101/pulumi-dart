// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Notification resources.
class const NotificationState({
  /// The name of the bucket.
  final pulumi.Input<String?>? bucket,

  /// A set of key/value attribute pairs to attach to each Cloud PubSub message published for this notification subscription
  final pulumi.Input<Map<String, String>?>? customAttributes,

  /// List of event type filters for this notification config. If not specified, Cloud Storage will send notifications for all event types. The valid types are: `"OBJECT_FINALIZE"`, `"OBJECT_METADATA_UPDATE"`, `"OBJECT_DELETE"`, `"OBJECT_ARCHIVE"`
  final pulumi.Input<List<String>?>? eventTypes,

  /// The ID of the created notification.
  final pulumi.Input<String?>? notificationId,

  /// Specifies a prefix path filter for this notification config. Cloud Storage will only send notifications for objects in this bucket whose names begin with the specified prefix.
  final pulumi.Input<String?>? objectNamePrefix,

  /// The desired content of the Payload. One of `"JSON_API_V1"` or `"NONE"`.
  final pulumi.Input<String?>? payloadFormat,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// The Cloud PubSub topic to which this subscription publishes. Expects either the
  /// topic name, assumed to belong to the default GCP provider project, or the project-level name,
  /// i.e. `projects/my-gcp-project/topics/my-topic` or `my-topic`. If the project is not set in the provider,
  /// you will need to use the project-level name.
  ///
  /// - - -
  final pulumi.Input<String?>? topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'customAttributes': ?customAttributes,
      'eventTypes': ?eventTypes,
      'notificationId': ?notificationId,
      'objectNamePrefix': ?objectNamePrefix,
      'payloadFormat': ?payloadFormat,
      'selfLink': ?selfLink,
      'topic': ?topic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      customAttributes: pulumi.decodeOptionalInput(
        map['customAttributes'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      eventTypes: pulumi.decodeOptionalInput(
        map['eventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      notificationId: pulumi.decodeOptionalInput(
        map['notificationId'],
        pulumi.decodeString,
      ),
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
    );
  }
}
