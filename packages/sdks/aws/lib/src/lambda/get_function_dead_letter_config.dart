// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFunctionDeadLetterConfig({
  /// ARN of an SNS topic or SQS queue to notify when an invocation fails.
  required final pulumi.Input<String> targetArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'targetArn': targetArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetArn: pulumi.decodeInput(map['targetArn'], pulumi.decodeString),
    );
  }
}
