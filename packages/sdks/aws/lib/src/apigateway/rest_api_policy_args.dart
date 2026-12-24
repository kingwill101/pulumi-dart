// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_rest_api_policy_rest_api_policy_args_doc}
/// The set of arguments for RestApiPolicy.
/// {@endtemplate}
/// {@macro pulumi_apigateway_rest_api_policy_rest_api_policy_args_doc}
class const RestApiPolicyArgs({
  /// JSON formatted policy document that controls access to the API Gateway.
  required final pulumi.Input<String> policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the REST API.
  required final pulumi.Input<String> restApiId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy': policy,
      'region': ?region,
      'restApiId': restApiId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      restApiId: pulumi.decodeInput(map['restApiId'], pulumi.decodeString),
    );
  }
}
