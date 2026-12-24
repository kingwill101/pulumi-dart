// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_group_members_member.dart';

/// Result data returned by getUserGroupMembers.
class const GetUserGroupMembersResult({
  /// Account identifier tag.
  final String? accountId,

  /// The sort order of returned user group members by email.
  /// Available values: "asc", "desc".
  final String? direction,

  /// A string used for filtering members by partial email match.
  final String? fuzzyEmail,

  /// User Group identifier tag.
  final String? id,

  /// List of members in the user group.
  final List<GetUserGroupMembersMember>? members,

  /// User Group identifier tag.
  final String? userGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'fuzzyEmail': ?fuzzyEmail,
      'id': ?id,
      'members': ?switch (members) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetUserGroupMembersMember,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'userGroupId': ?userGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      fuzzyEmail: pulumi.decodeOptional(map['fuzzyEmail'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      members: pulumi.decodeOptional(
        map['members'],
        (value) =>
            pulumi.decodeObjectList(value, GetUserGroupMembersMember.fromMap),
      ),
      userGroupId: pulumi.decodeOptional(
        map['userGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
