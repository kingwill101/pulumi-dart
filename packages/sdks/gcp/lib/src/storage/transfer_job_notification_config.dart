// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TransferJobNotificationConfig({
  /// Event types for which a notification is desired. If empty, send notifications for all event types. The valid types are "TRANSFER_OPERATION_SUCCESS", "TRANSFER_OPERATION_FAILED", "TRANSFER_OPERATION_ABORTED".
  final pulumi.Input<List<String>?>? eventTypes,

  /// The desired format of the notification message payloads. One of "NONE" or "JSON".
  required final pulumi.Input<String> payloadFormat,

  /// The Topic.name of the Pub/Sub topic to which to publish notifications. Must be of the format: projects/{project}/topics/{topic}. Not matching this format results in an INVALID_ARGUMENT error.
  required final pulumi.Input<String> pubsubTopic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventTypes': ?eventTypes,
      'payloadFormat': payloadFormat,
      'pubsubTopic': pubsubTopic,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventTypes: pulumi.decodeOptionalInput(
        map['eventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      payloadFormat: pulumi.decodeInput(
        map['payloadFormat'],
        pulumi.decodeString,
      ),
      pubsubTopic: pulumi.decodeInput(map['pubsubTopic'], pulumi.decodeString),
    );
  }
}
