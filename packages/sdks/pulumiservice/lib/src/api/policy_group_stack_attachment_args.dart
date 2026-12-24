// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_policy_group_stack_attachment_args_doc}
/// The set of arguments for PolicyGroupStackAttachment.
/// {@endtemplate}
/// {@macro pulumi_api_policy_group_stack_attachment_args_doc}
class const PolicyGroupStackAttachmentArgs({
  /// The name
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// The policy group name
  required final pulumi.Input<String> policyGroup,

  /// The routing project
  required final pulumi.Input<String> routingProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'orgName': orgName,
      'policyGroup': policyGroup,
      'routingProject': routingProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      policyGroup: pulumi.decodeInput(map['policyGroup'], pulumi.decodeString),
      routingProject: pulumi.decodeInput(
        map['routingProject'],
        pulumi.decodeString,
      ),
    );
  }
}
