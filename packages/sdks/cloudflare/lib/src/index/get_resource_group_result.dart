// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_resource_group_meta.dart';
import 'get_resource_group_scope.dart';

/// Result data returned by getResourceGroup.
class const GetResourceGroupResult({
  /// Account identifier tag.
  final String? accountId,

  /// Identifier of the resource group.
  final String? id,

  /// Attributes associated to the resource group.
  final GetResourceGroupMeta? meta,

  /// Name of the resource group.
  final String? name,

  /// Resource Group identifier tag.
  final String? resourceGroupId,

  /// The scope associated to the resource group
  final List<GetResourceGroupScope>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'id': ?id,
      'meta': ?meta?.toMap(),
      'name': ?name,
      'resourceGroupId': ?resourceGroupId,
      'scopes': ?switch (scopes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetResourceGroupScope, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      meta: pulumi.decodeNullableObject(
        map['meta'],
        GetResourceGroupMeta.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupId: pulumi.decodeOptional(
        map['resourceGroupId'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) =>
            pulumi.decodeObjectList(value, GetResourceGroupScope.fromMap),
      ),
    );
  }
}
