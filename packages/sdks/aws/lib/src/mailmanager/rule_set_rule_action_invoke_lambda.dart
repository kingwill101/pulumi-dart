// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RuleSetRuleActionInvokeLambda({
  /// Policy applied when the action fails.
  final pulumi.Input<String?>? actionFailurePolicy,

  /// ARN of the Lambda function.
  required final pulumi.Input<String> functionArn,

  /// Lambda invocation type.
  required final pulumi.Input<String> invocationType,

  /// Maximum retry time in minutes.
  final pulumi.Input<int?>? retryTimeMinutes,

  /// ARN of the IAM role used to invoke the function.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionFailurePolicy': ?actionFailurePolicy,
      'functionArn': functionArn,
      'invocationType': invocationType,
      'retryTimeMinutes': ?retryTimeMinutes,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionFailurePolicy: pulumi.decodeOptionalInput(
        map['actionFailurePolicy'],
        pulumi.decodeString,
      ),
      functionArn: pulumi.decodeInput(map['functionArn'], pulumi.decodeString),
      invocationType: pulumi.decodeInput(
        map['invocationType'],
        pulumi.decodeString,
      ),
      retryTimeMinutes: pulumi.decodeOptionalInput(
        map['retryTimeMinutes'],
        pulumi.decodeInt,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
