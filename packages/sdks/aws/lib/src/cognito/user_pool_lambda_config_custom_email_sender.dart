// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolLambdaConfigCustomEmailSender({
  /// Lambda ARN of the Lambda function that Amazon Cognito triggers to send email notifications to users.
  required final pulumi.Input<String> lambdaArn,

  /// The Lambda version represents the signature of the "request" attribute in the "event" information Amazon Cognito passes to your custom email Lambda function. The only supported value is `V1_0`.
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
