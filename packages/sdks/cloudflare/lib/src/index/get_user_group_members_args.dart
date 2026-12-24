// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_user_group_members_get_user_group_members_args_doc}
/// Arguments for getUserGroupMembers.
/// {@endtemplate}
/// {@macro pulumi_index_get_user_group_members_get_user_group_members_args_doc}
class const GetUserGroupMembersArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,

  /// The sort order of returned user group members by email.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// A string used for filtering members by partial email match.
  final pulumi.Input<String?>? fuzzyEmail,

  /// User Group identifier tag.
  required final pulumi.Input<String> userGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'direction': ?direction,
      'fuzzyEmail': ?fuzzyEmail,
      'userGroupId': userGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      fuzzyEmail: pulumi.decodeOptionalInput(
        map['fuzzyEmail'],
        pulumi.decodeString,
      ),
      userGroupId: pulumi.decodeInput(map['userGroupId'], pulumi.decodeString),
    );
  }
}
