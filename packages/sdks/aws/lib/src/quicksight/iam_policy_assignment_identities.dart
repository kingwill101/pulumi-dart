// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IamPolicyAssignmentIdentities({
  /// Array of QuickSight group names to assign the policy to.
  final pulumi.Input<List<String>?>? groups,

  /// Array of QuickSight user names to assign the policy to.
  final pulumi.Input<List<String>?>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'groups': ?groups, 'users': ?users};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      users: pulumi.decodeOptionalInput(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
