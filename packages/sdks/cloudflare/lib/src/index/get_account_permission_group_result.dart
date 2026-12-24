// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_permission_group_meta.dart';

/// Result data returned by getAccountPermissionGroup.
class const GetAccountPermissionGroupResult({
  /// Account identifier tag.
  final String? accountId,

  /// Identifier of the permission group.
  final String? id,

  /// Attributes associated to the permission group.
  final GetAccountPermissionGroupMeta? meta,

  /// Name of the permission group.
  final String? name,

  /// Permission Group identifier tag.
  final String? permissionGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'meta': ?meta?.toMap(),
      'name': ?name,
      'permissionGroupId': ?permissionGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      meta: pulumi.decodeNullableObject(
        map['meta'],
        GetAccountPermissionGroupMeta.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissionGroupId: pulumi.decodeOptional(
        map['permissionGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
