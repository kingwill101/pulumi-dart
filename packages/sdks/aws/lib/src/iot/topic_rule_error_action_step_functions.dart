// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionStepFunctions({
  /// The prefix used to generate, along with a UUID, the unique state machine execution name.
  final pulumi.Input<String?>? executionNamePrefix,

  /// The ARN of the IAM role that grants access to start execution of the state machine.
  required final pulumi.Input<String> roleArn,

  /// The name of the Step Functions state machine whose execution will be started.
  required final pulumi.Input<String> stateMachineName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionNamePrefix': ?executionNamePrefix,
      'roleArn': roleArn,
      'stateMachineName': stateMachineName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionNamePrefix: pulumi.decodeOptionalInput(
        map['executionNamePrefix'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      stateMachineName: pulumi.decodeInput(
        map['stateMachineName'],
        pulumi.decodeString,
      ),
    );
  }
}
