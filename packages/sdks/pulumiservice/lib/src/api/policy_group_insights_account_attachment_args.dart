// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_policy_group_insights_account_attachment_args_doc}
/// The set of arguments for PolicyGroupInsightsAccountAttachment.
/// {@endtemplate}
/// {@macro pulumi_api_policy_group_insights_account_attachment_args_doc}
class const PolicyGroupInsightsAccountAttachmentArgs({
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The policy group name
  required final pulumi.Input<String> policyGroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'orgName': orgName,
      'policyGroup': policyGroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      policyGroup: pulumi.decodeInput(map['policyGroup'], pulumi.decodeString),
    );
  }
}
