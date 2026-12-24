// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssessmentTemplateEventSubscription({
  /// The event for which you want to receive SNS notifications. Valid values are `ASSESSMENT_RUN_STARTED`, `ASSESSMENT_RUN_COMPLETED`, `ASSESSMENT_RUN_STATE_CHANGED`, and `FINDING_REPORTED`.
  required final pulumi.Input<String> event,

  /// The ARN of the SNS topic to which notifications are sent.
  required final pulumi.Input<String> topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'event': event, 'topicArn': topicArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      event: pulumi.decodeInput(map['event'], pulumi.decodeString),
      topicArn: pulumi.decodeInput(map['topicArn'], pulumi.decodeString),
    );
  }
}
