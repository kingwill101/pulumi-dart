// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_policy_attachment_policy_attachment_args_doc}
/// The set of arguments for PolicyAttachment.
/// {@endtemplate}
/// {@macro pulumi_iam_policy_attachment_policy_attachment_args_doc}
class const PolicyAttachmentArgs({
  /// Group(s) the policy should be applied to.
  final pulumi.Input<List<dynamic>?>? groups,

  /// Name of the attachment. This cannot be an empty string.
  final pulumi.Input<String?>? name,

  /// ARN of the policy you want to apply. Typically this should be a reference to the ARN of another resource to ensure dependency ordering, such as `aws_iam_policy.example.arn`.
  required final pulumi.Input<String> policyArn,

  /// Role(s) the policy should be applied to.
  final pulumi.Input<List<dynamic>?>? roles,

  /// User(s) the policy should be applied to.
  final pulumi.Input<List<dynamic>?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groups': ?groups,
      'name': ?name,
      'policyArn': policyArn,
      'roles': ?roles,
      'users': ?users,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyArn: pulumi.decodeInput(map['policyArn'], pulumi.decodeString),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      users: pulumi.decodeOptionalInput(
        map['users'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
  }
}
