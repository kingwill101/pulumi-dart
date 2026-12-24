// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReceiptRuleSnsAction({
  /// Encoding to use for the email within the Amazon SNS notification. Default value is `UTF-8`.
  final pulumi.Input<String?>? encoding,

  /// Position of the action in the receipt rule.
  required final pulumi.Input<int> position,

  /// ARN of an SNS topic to notify.
  required final pulumi.Input<String> topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encoding': ?encoding,
      'position': position,
      'topicArn': topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
      position: pulumi.decodeInput(map['position'], pulumi.decodeInt),
      topicArn: pulumi.decodeInput(map['topicArn'], pulumi.decodeString),
    );
  }
}
