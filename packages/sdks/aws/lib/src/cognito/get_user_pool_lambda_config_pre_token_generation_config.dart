// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserPoolLambdaConfigPreTokenGenerationConfig({
  /// - ARN of the Lambda function.
  required final pulumi.Input<String> lambdaArn,

  /// - Version of the Lambda function.
  required final pulumi.Input<String> lambdaVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lambdaArn': lambdaArn,
      'lambdaVersion': lambdaVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambdaArn: pulumi.decodeInput(map['lambdaArn'], pulumi.decodeString),
      lambdaVersion: pulumi.decodeInput(
        map['lambdaVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
