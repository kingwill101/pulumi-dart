// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_api_token_permission_groups_permission_group.dart';

/// Result data returned by getAccountApiTokenPermissionGroups.
class const GetAccountApiTokenPermissionGroupsResult({
  /// Account identifier tag.
  final String? accountId,

  /// Filter by the name of the permission group.
  /// The value must be URL-encoded.
  final String? name,
  final List<GetAccountApiTokenPermissionGroupsPermissionGroup>?
  permissionGroups,

  /// Filter by the scope of the permission group.
  /// The value must be URL-encoded.
  final String? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'name': ?name,
      'permissionGroups': ?switch (permissionGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountApiTokenPermissionGroupsPermissionGroup,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissionGroups: pulumi.decodeOptional(
        map['permissionGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountApiTokenPermissionGroupsPermissionGroup.fromMap,
        ),
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
    );
  }
}
