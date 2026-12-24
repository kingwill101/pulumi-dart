// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudresourcemanager_v1_get_organization_iam_policy_args_doc}
/// Arguments for getOrganizationIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_cloudresourcemanager_v1_get_organization_iam_policy_args_doc}
class const GetOrganizationIamPolicyArgs({
  required final pulumi.Input<String> organizationId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'organizationId': organizationId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
    );
  }
}
