// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'user_group_members_member.dart';

/// Input properties used for looking up and filtering UserGroupMembers resources.
class const UserGroupMembersState({
  /// Account identifier tag.
  final pulumi.Input<String?>? accountId,

  /// The sort order of returned user group members by email.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// A string used for filtering members by partial email match.
  final pulumi.Input<String?>? fuzzyEmail,
  final pulumi.Input<List<UserGroupMembersMember>?>? members,

  /// Page number of paginated results.
  final pulumi.Input<double?>? page,

  /// Maximum number of results per page.
  final pulumi.Input<double?>? perPage,

  /// User Group identifier tag.
  final pulumi.Input<String?>? userGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'direction': ?direction,
      'fuzzyEmail': ?fuzzyEmail,
      'members':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserGroupMembersMember>,
            List<Map<String, dynamic>>
          >(
            members,
            (value) =>
                pulumi.Input.encodeList<
                  UserGroupMembersMember,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'page': ?page,
      'perPage': ?perPage,
      'userGroupId': ?userGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      fuzzyEmail: pulumi.decodeOptionalInput(
        map['fuzzyEmail'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) =>
            pulumi.decodeObjectList(value, UserGroupMembersMember.fromMap),
      ),
      page: pulumi.decodeOptionalInput(map['page'], pulumi.decodeNumber),
      perPage: pulumi.decodeOptionalInput(map['perPage'], pulumi.decodeNumber),
      userGroupId: pulumi.decodeOptionalInput(
        map['userGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
