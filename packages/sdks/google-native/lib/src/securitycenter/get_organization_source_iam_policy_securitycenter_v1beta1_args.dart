// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v1beta1_get_organization_source_iam_policy_securitycenter_v1beta1_args_doc}
/// Arguments for getOrganizationSourceIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v1beta1_get_organization_source_iam_policy_securitycenter_v1beta1_args_doc}
class const GetOrganizationSourceIamPolicySecuritycenterV1beta1Args({
  required final pulumi.Input<String> organizationId,
  required final pulumi.Input<String> sourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organizationId': organizationId,
      'sourceId': sourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      sourceId: pulumi.decodeInput(map['sourceId'], pulumi.decodeString),
    );
  }
}
