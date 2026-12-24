// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_share_acl.dart';

/// Result data returned by getShare.
class const GetShareResult({
  /// One or more acl blocks as defined below.
  final List<GetShareAcl>? acls,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A map of custom file share metadata.
  final Map<String, String>? metadata,
  final String? name,

  /// The quota of the File Share in GB.
  final int? quota,

  /// The ID that is supposed to be used as the `scope` of an `azurermRoleAssignmet` for this File Share.
  final String? rbacScopeId,
  final String? resourceManagerId,
  final String? storageAccountId,
  final String? storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acls': ?switch (acls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetShareAcl, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'metadata': ?metadata,
      'name': ?name,
      'quota': ?quota,
      'rbacScopeId': ?rbacScopeId,
      'resourceManagerId': ?resourceManagerId,
      'storageAccountId': ?storageAccountId,
      'storageAccountName': ?storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acls: pulumi.decodeOptional(
        map['acls'],
        (value) => pulumi.decodeObjectList(value, GetShareAcl.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      quota: pulumi.decodeOptional(map['quota'], pulumi.decodeInt),
      rbacScopeId: pulumi.decodeOptional(
        map['rbacScopeId'],
        pulumi.decodeString,
      ),
      resourceManagerId: pulumi.decodeOptional(
        map['resourceManagerId'],
        pulumi.decodeString,
      ),
      storageAccountId: pulumi.decodeOptional(
        map['storageAccountId'],
        pulumi.decodeString,
      ),
      storageAccountName: pulumi.decodeOptional(
        map['storageAccountName'],
        pulumi.decodeString,
      ),
    );
  }
}
