// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Object that describes the topic information.
class TopicResponse {
  /// The topic path for messages published to an MQTT broker.
  final pulumi.Input<String> path;

  /// When set to 'Keep', messages published to an MQTT broker will have the retain flag set. Default: 'Never'.
  final pulumi.Input<String?>? retain;

  /// Creates a new [TopicResponse].
  /// [path] The topic path for messages published to an MQTT broker.
  /// [retain] When set to 'Keep', messages published to an MQTT broker will have the retain flag set. Default: 'Never'.
  new({required this.path, pulumi.Input<String?>? retain})
    : retain = retain ?? pulumi.Input.fromValue('Never');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'path': path, 'retain': ?retain};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      retain: pulumi.decodeOptionalInput(map['retain'], pulumi.decodeString),
    );
  }
}
