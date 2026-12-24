// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ReceiptRuleStopAction({
  /// Position of the action in the receipt rule.
  required final pulumi.Input<int> position,

  /// Scope to apply. The only acceptable value is `RuleSet`.
  required final pulumi.Input<String> scope,

  /// ARN of an SNS topic to notify.
  final pulumi.Input<String?>? topicArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'position': position,
      'scope': scope,
      'topicArn': ?topicArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      position: pulumi.decodeInput(map['position'], pulumi.decodeInt),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
      topicArn: pulumi.decodeOptionalInput(
        map['topicArn'],
        pulumi.decodeString,
      ),
    );
  }
}
