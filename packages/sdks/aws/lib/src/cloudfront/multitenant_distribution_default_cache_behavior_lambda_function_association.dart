// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionDefaultCacheBehaviorLambdaFunctionAssociation({
  /// Specific event to trigger this function. Valid values: `viewer-request`, `origin-request`, `viewer-response`, `origin-response`.
  required final pulumi.Input<String> eventType,

  /// When set to true, the request body is exposed to the Lambda function. Default: `false`.
  final pulumi.Input<bool?>? includeBody,

  /// ARN of the Lambda function.
  required final pulumi.Input<String> lambdaFunctionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventType': eventType,
      'includeBody': ?includeBody,
      'lambdaFunctionArn': lambdaFunctionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventType: pulumi.decodeInput(map['eventType'], pulumi.decodeString),
      includeBody: pulumi.decodeOptionalInput(
        map['includeBody'],
        pulumi.decodeBool,
      ),
      lambdaFunctionArn: pulumi.decodeInput(
        map['lambdaFunctionArn'],
        pulumi.decodeString,
      ),
    );
  }
}
