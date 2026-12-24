// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_projects_iam_member_remove_iam_member_remove_args_doc}
/// The set of arguments for IamMemberRemove.
/// {@endtemplate}
/// {@macro pulumi_projects_iam_member_remove_iam_member_remove_args_doc}
class const IamMemberRemoveArgs({
  /// The IAM principal that should not have the target role.
  /// Each entry can have one of the following values:
  /// * **user:{emailid}**: An email address that represents a specific Google account. For example, alice@gmail.com or joe@example.com.
  /// * **serviceAccount:{emailid}**: An email address that represents a service account. For example, my-other-app@appspot.gserviceaccount.com.
  /// * **group:{emailid}**: An email address that represents a Google group. For example, admins@example.com.
  /// * **domain:{domain}**: A G Suite domain (primary, instead of alias) name that represents all the users of that domain. For example, google.com or example.com.
  required final pulumi.Input<String> member,

  /// The project id of the target project.
  required final pulumi.Input<String> project,

  /// The target role that should be removed.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'member': member,
      'project': project,
      'role': role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      member: pulumi.decodeInput(map['member'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
