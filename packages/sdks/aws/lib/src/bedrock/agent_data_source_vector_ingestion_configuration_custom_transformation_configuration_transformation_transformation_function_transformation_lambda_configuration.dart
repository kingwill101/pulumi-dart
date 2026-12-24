// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentDataSourceVectorIngestionConfigurationCustomTransformationConfigurationTransformationTransformationFunctionTransformationLambdaConfiguration({
  /// ARN of the Lambda to use for custom transformation.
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
