// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_connect_get_lambda_function_association_get_lambda_function_association_args_doc}
/// Arguments for getLambdaFunctionAssociation.
/// {@endtemplate}
/// {@macro pulumi_connect_get_lambda_function_association_get_lambda_function_association_args_doc}
class const GetLambdaFunctionAssociationArgs({
  /// ARN of the Lambda Function, omitting any version or alias qualifier.
  required final pulumi.Input<String> functionArn,

  /// Identifier of the Amazon Connect instance. You can find the instanceId in the ARN of the instance.
  required final pulumi.Input<String> instanceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'functionArn': functionArn,
      'instanceId': instanceId,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      functionArn: pulumi.decodeInput(map['functionArn'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
