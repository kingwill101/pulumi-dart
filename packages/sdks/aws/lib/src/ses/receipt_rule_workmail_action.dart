// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReceiptRuleWorkmailAction({
  /// ARN of the WorkMail organization.
  required final pulumi.Input<String> organizationArn,

  /// Position of the action in the receipt rule.
  required final pulumi.Input<int> position,

  /// ARN of an SNS topic to notify.
  final pulumi.Input<String?>? topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationArn': organizationArn,
      'position': position,
      'topicArn': ?topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationArn: pulumi.decodeInput(
        map['organizationArn'],
        pulumi.decodeString,
      ),
      position: pulumi.decodeInput(map['position'], pulumi.decodeInt),
      topicArn: pulumi.decodeOptionalInput(
        map['topicArn'],
        pulumi.decodeString,
      ),
    );
  }
}
