// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionRepublish({
  /// The Quality of Service (QoS) level to use when republishing messages. Valid values are 0 or 1. The default value is 0.
  final pulumi.Input<int?>? qos,

  /// The ARN of the IAM role that grants access.
  required final pulumi.Input<String> roleArn,

  /// The name of the MQTT topic the message should be republished to.
  required final pulumi.Input<String> topic,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'qos': ?qos, 'roleArn': roleArn, 'topic': topic};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      qos: pulumi.decodeOptionalInput(map['qos'], pulumi.decodeInt),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      topic: pulumi.decodeInput(map['topic'], pulumi.decodeString),
    );
  }
}
