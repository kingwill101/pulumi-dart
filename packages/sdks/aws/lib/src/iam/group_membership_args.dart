// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_group_membership_group_membership_args_doc}
/// The set of arguments for GroupMembership.
/// {@endtemplate}
/// {@macro pulumi_iam_group_membership_group_membership_args_doc}
class const GroupMembershipArgs({
  /// The IAM Group name to attach the list of `users` to
  required final pulumi.Input<String> group,

  /// The name to identify the Group Membership
  final pulumi.Input<String?>? name,

  /// A list of IAM User names to associate with the Group
  required final pulumi.Input<List<String>> users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'group': group, 'name': ?name, 'users': users};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeInput(map['group'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      users: pulumi.decodeInput(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
