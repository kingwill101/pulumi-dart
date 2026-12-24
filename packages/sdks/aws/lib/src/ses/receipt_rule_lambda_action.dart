// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReceiptRuleLambdaAction({
  /// ARN of the Lambda function to invoke.
  required final pulumi.Input<String> functionArn,

  /// `Event` or `RequestResponse`.
  final pulumi.Input<String?>? invocationType,

  /// Position of the action in the receipt rule.
  required final pulumi.Input<int> position,

  /// ARN of an SNS topic to notify.
  final pulumi.Input<String?>? topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionArn': functionArn,
      'invocationType': ?invocationType,
      'position': position,
      'topicArn': ?topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionArn: pulumi.decodeInput(map['functionArn'], pulumi.decodeString),
      invocationType: pulumi.decodeOptionalInput(
        map['invocationType'],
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
