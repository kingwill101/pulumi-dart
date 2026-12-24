// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_user_group_membership_user_group_membership_args_doc}
/// The set of arguments for UserGroupMembership.
/// {@endtemplate}
/// {@macro pulumi_iam_user_group_membership_user_group_membership_args_doc}
class const UserGroupMembershipArgs({
  /// A list of IAM Groups to add the user to
  required final pulumi.Input<List<String>> groups,

  /// The name of the IAM User to add to groups
  required final pulumi.Input<String> user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groups': groups, 'user': user};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
    );
  }
}
