// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreEvaluatorEvaluatorConfigCodeBasedLambdaConfig({
  /// ARN of the Lambda function that runs the evaluation.
  required final pulumi.Input<String> lambdaArn,

  /// Time in seconds to wait for the Lambda function before timing out. Defaults to 60. Range 1–300.
  final pulumi.Input<int?>? lambdaTimeoutInSeconds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lambdaArn': lambdaArn,
      'lambdaTimeoutInSeconds': ?lambdaTimeoutInSeconds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambdaArn: pulumi.decodeInput(map['lambdaArn'], pulumi.decodeString),
      lambdaTimeoutInSeconds: pulumi.decodeOptionalInput(
        map['lambdaTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
