// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetResponsePlanIncidentTemplateNotificationTarget({
  /// The ARN of the Amazon SNS topic.
  required final pulumi.Input<String> snsTopicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'snsTopicArn': snsTopicArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snsTopicArn: pulumi.decodeInput(map['snsTopicArn'], pulumi.decodeString),
    );
  }
}
