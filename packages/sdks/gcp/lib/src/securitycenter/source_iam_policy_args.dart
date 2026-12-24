// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_source_iam_policy_source_iam_policy_args_doc}
/// The set of arguments for SourceIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_source_iam_policy_source_iam_policy_args_doc}
class const SourceIamPolicyArgs({
  /// The organization whose Cloud Security Command Center the Source
  /// lives in.
  required final pulumi.Input<String> organization,
  required final pulumi.Input<String> policyData,
  required final pulumi.Input<String> source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'organization': organization,
      'policyData': policyData,
      'source': source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
      policyData: pulumi.decodeInput(map['policyData'], pulumi.decodeString),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
    );
  }
}
