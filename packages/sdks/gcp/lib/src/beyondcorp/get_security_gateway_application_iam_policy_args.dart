// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_beyondcorp_get_security_gateway_application_iam_policy_get_security_gateway_application_iam_policy_args_doc}
/// Arguments for getSecurityGatewayApplicationIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_beyondcorp_get_security_gateway_application_iam_policy_get_security_gateway_application_iam_policy_args_doc}
class const GetSecurityGatewayApplicationIamPolicyArgs({
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> applicationId,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the project will be parsed from the identifier of the parent resource. If no project is provided in the parent identifier and no project is specified, the provider project is used.
  final pulumi.Input<String?>? project,

  /// ID of the Security Gateway resource this belongs to. Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> securityGatewayId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'project': ?project,
      'securityGatewayId': securityGatewayId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      securityGatewayId: pulumi.decodeInput(
        map['securityGatewayId'],
        pulumi.decodeString,
      ),
    );
  }
}
