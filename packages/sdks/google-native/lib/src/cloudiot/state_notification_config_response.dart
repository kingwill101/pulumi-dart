// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration for notification of new states received from the device.
class const StateNotificationConfigResponse({
  /// A Cloud Pub/Sub topic name. For example, `projects/myProject/topics/deviceEvents`.
  required final pulumi.Input<String> pubsubTopicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'pubsubTopicName': pubsubTopicName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsubTopicName: pulumi.decodeInput(
        map['pubsubTopicName'],
        pulumi.decodeString,
      ),
    );
  }
}
