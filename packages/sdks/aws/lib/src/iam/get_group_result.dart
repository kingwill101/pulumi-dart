// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_user.dart';

/// Result data returned by getGroup.
class const GetGroupResult({
  /// User ARN.
  final String? arn,

  /// Stable and unique string identifying the group.
  final String? groupId,
  final String? groupName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Path to the IAM user.
  final String? path,

  /// List of objects containing group member information. See below.
  final List<GetGroupUser>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'groupId': ?groupId,
      'groupName': ?groupName,
      'id': ?id,
      'path': ?path,
      'users': ?switch (users) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGroupUser, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      groupId: pulumi.decodeOptional(map['groupId'], pulumi.decodeString),
      groupName: pulumi.decodeOptional(map['groupName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      path: pulumi.decodeOptional(map['path'], pulumi.decodeString),
      users: pulumi.decodeOptional(
        map['users'],
        (value) => pulumi.decodeObjectList(value, GetGroupUser.fromMap),
      ),
    );
  }
}
