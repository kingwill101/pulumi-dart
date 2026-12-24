// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apigee_v1_get_organization_environment_iam_policy_args_doc}
/// Arguments for getOrganizationEnvironmentIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_get_organization_environment_iam_policy_args_doc}
class const GetOrganizationEnvironmentIamPolicyArgs({
  required final pulumi.Input<String> environmentId,
  final pulumi.Input<int?>? optionsRequestedPolicyVersion,
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': environmentId,
      'optionsRequestedPolicyVersion': ?optionsRequestedPolicyVersion,
      'organizationId': organizationId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      optionsRequestedPolicyVersion: pulumi.decodeOptionalInput(
        map['optionsRequestedPolicyVersion'],
        pulumi.decodeInt,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
