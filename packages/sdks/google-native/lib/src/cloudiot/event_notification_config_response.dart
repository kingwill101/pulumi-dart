// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The configuration for forwarding telemetry events.
class const EventNotificationConfigResponse({
  /// A Cloud Pub/Sub topic name. For example, `projects/myProject/topics/deviceEvents`.
  required final pulumi.Input<String> pubsubTopicName,

  /// If the subfolder name matches this string exactly, this configuration will be used. The string must not include the leading '/' character. If empty, all strings are matched. This field is used only for telemetry events; subfolders are not supported for state changes.
  required final pulumi.Input<String> subfolderMatches,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pubsubTopicName': pubsubTopicName,
      'subfolderMatches': subfolderMatches,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pubsubTopicName: pulumi.decodeInput(
        map['pubsubTopicName'],
        pulumi.decodeString,
      ),
      subfolderMatches: pulumi.decodeInput(
        map['subfolderMatches'],
        pulumi.decodeString,
      ),
    );
  }
}
