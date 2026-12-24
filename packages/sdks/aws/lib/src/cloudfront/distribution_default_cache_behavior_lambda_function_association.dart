// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionDefaultCacheBehaviorLambdaFunctionAssociation({
  /// Specific event to trigger this function. Valid values: `viewer-request`, `origin-request`, `viewer-response`, `origin-response`.
  required final pulumi.Input<String> eventType,

  /// When set to true it exposes the request body to the lambda function. Defaults to false. Valid values: `true`, `false`.
  final pulumi.Input<bool?>? includeBody,

  /// ARN of the Lambda function.
  required final pulumi.Input<String> lambdaArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventType': eventType,
      'includeBody': ?includeBody,
      'lambdaArn': lambdaArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      includeBody: pulumi.decodeOptionalInput(
        map['includeBody'],
        pulumi.decodeBool,
      ),
      lambdaArn: pulumi.decodeInput(map['lambdaArn'], pulumi.decodeString),
    );
  }
}
