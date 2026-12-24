// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_group_filter.dart';
import 'get_user_group_policy.dart';

/// Result data returned by getUserGroup.
class const GetUserGroupResult({
  /// Account identifier tag.
  final String? accountId,

  /// Timestamp for the creation of the user group
  final String? createdOn,
  final GetUserGroupFilter? filter,

  /// User Group identifier tag.
  final String? id,

  /// Last time the user group was modified.
  final String? modifiedOn,

  /// Name of the user group.
  final String? name,

  /// Policies attached to the User group
  final List<GetUserGroupPolicy>? policies,

  /// User Group identifier tag.
  final String? userGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'createdOn': ?createdOn,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'policies': ?switch (policies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetUserGroupPolicy, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'userGroupId': ?userGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetUserGroupFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policies: pulumi.decodeOptional(
        map['policies'],
        (value) => pulumi.decodeObjectList(value, GetUserGroupPolicy.fromMap),
      ),
      userGroupId: pulumi.decodeOptional(
        map['userGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
