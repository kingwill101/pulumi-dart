// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigateway_get_api_config_iam_policy_get_api_config_iam_policy_args_doc}
/// Arguments for getApiConfigIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_apigateway_get_api_config_iam_policy_get_api_config_iam_policy_args_doc}
class const GetApiConfigIamPolicyArgs({
  /// The API to attach the config to.
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> api,

  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> apiConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the project will be parsed from the identifier of the parent resource. If no project is provided in the parent identifier and no project is specified, the provider project is used.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'api': api,
      'apiConfig': apiConfig,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      api: pulumi.decodeInput(map['api'], pulumi.decodeString),
      apiConfig: pulumi.decodeInput(map['apiConfig'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
