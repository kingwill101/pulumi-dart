// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleActionPublishToSns({
  /// Policy applied when the action fails.
  final pulumi.Input<String?>? actionFailurePolicy,

  /// Email encoding in the notification.
  final pulumi.Input<String?>? encoding,

  /// Notification payload type.
  final pulumi.Input<String?>? payloadType,

  /// ARN of the IAM role used to publish the email.
  required final pulumi.Input<String> roleArn,

  /// ARN of the SNS topic.
  required final pulumi.Input<String> topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionFailurePolicy': ?actionFailurePolicy,
      'encoding': ?encoding,
      'payloadType': ?payloadType,
      'roleArn': roleArn,
      'topicArn': topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionFailurePolicy: pulumi.decodeOptionalInput(
        map['actionFailurePolicy'],
        pulumi.decodeString,
      ),
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
      payloadType: pulumi.decodeOptionalInput(
        map['payloadType'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      topicArn: pulumi.decodeInput(map['topicArn'], pulumi.decodeString),
    );
  }
}
