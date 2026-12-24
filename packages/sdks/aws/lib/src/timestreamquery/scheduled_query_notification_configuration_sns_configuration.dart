// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduledQueryNotificationConfigurationSnsConfiguration({
  /// SNS topic ARN that the scheduled query status notifications will be sent to.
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
