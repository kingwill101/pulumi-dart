// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UserGroupMembership resources.
class const UserGroupMembershipState({
  /// A list of IAM Groups to add the user to
  final pulumi.Input<List<String>?>? groups,

  /// The name of the IAM User to add to groups
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groups': ?groups, 'user': ?user};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
