// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNotificationChannelSn({
  /// ARN of an Amazon Simple Notification Service topic.
  required final pulumi.Input<String> topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'topicArn': topicArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topicArn: pulumi.decodeInput(map['topicArn'], pulumi.decodeString),
    );
  }
}
