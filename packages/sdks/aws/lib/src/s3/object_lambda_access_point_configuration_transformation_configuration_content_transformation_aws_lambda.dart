// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ObjectLambdaAccessPointConfigurationTransformationConfigurationContentTransformationAwsLambda({
  /// ARN of the AWS Lambda function.
  required final pulumi.Input<String> functionArn,

  /// Additional JSON that provides supplemental data to the Lambda function used to transform objects.
  final pulumi.Input<String?>? functionPayload,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionArn': functionArn,
      'functionPayload': ?functionPayload,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionArn: pulumi.decodeInput(map['functionArn'], pulumi.decodeString),
      functionPayload: pulumi.decodeOptionalInput(
        map['functionPayload'],
        pulumi.decodeString,
      ),
    );
  }
}
