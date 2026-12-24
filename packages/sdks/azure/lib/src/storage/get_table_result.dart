// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_table_acl.dart';

/// Result data returned by getTable.
class const GetTableResult({
  /// A mapping of ACLs for this Table.
  final List<GetTableAcl>? acls,

  /// The ID of the Storage Table.
  final String? id,
  final String? name,

  /// The Resource Manager ID of this Storage Table.
  final String? resourceManagerId,
  final String? storageAccountId,
  final String? storageAccountName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acls': ?switch (acls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetTableAcl, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'name': ?name,
      'resourceManagerId': ?resourceManagerId,
      'storageAccountId': ?storageAccountId,
      'storageAccountName': ?storageAccountName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acls: pulumi.decodeOptional(
        map['acls'],
        (value) => pulumi.decodeObjectList(value, GetTableAcl.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
