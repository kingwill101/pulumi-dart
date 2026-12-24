// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SdkvoiceSipMediaApplicationEndpoints({
  /// Valid ARN of the Lambda function, version, or alias. The function must be created in the same AWS Region as the SIP media application.
  required final pulumi.Input<String> lambdaArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lambdaArn': lambdaArn};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lambdaArn: pulumi.decodeInput(map['lambdaArn'], pulumi.decodeString),
    );
  }
}
