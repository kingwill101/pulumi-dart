// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_get_v2_organization_source_iam_policy_get_v2_organization_source_iam_policy_args_doc}
/// Arguments for getV2OrganizationSourceIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_get_v2_organization_source_iam_policy_get_v2_organization_source_iam_policy_args_doc}
class const GetV2OrganizationSourceIamPolicyArgs({
  /// The organization whose Cloud Security Command Center the Source
  /// lives in.
  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> organization,

  /// Used to find the parent resource to bind the IAM policy to
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'organization': organization, 'source': source};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
