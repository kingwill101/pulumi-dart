// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_groups_group.dart';

/// Result data returned by getUserGroups.
class const GetUserGroupsResult({
  /// List of groups. See `groups` below.
  final List<GetUserGroupsGroup>? groups,

  /// User pool identifier.
  final String? id,
  final String? region,
  final String? userPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groups': ?switch (groups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUserGroupsGroup, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'region': ?region,
      'userPoolId': ?userPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groups: pulumi.decodeOptional(
        map['groups'],
        (value) => pulumi.decodeObjectList(value, GetUserGroupsGroup.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      userPoolId: pulumi.decodeOptional(map['userPoolId'], pulumi.decodeString),
    );
  }
}
