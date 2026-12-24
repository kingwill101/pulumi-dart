// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'privilege_response.dart';
import 'role_response.dart';

/// Result data returned by getMongoDBResourceMongoRoleDefinition.
class const GetMongoDBResourceMongoRoleDefinitionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The database name for which access is being granted for this Role Definition.
  final String? databaseName,

  /// The unique resource identifier of the database account.
  final String? id,

  /// The name of the database account.
  final String? name,

  /// A set of privileges contained by the Role Definition. This will allow application of this Role Definition on the entire database account or any underlying Database / Collection. Scopes higher than Database are not enforceable as privilege.
  final List<PrivilegeResponse>? privileges,

  /// A user-friendly name for the Role Definition. Must be unique for the database account.
  final String? roleName,

  /// The set of roles inherited by this Role Definition.
  final List<RoleResponse>? roles,

  /// The type of Azure resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'databaseName': ?databaseName,
      'id': ?id,
      'name': ?name,
      'privileges': ?switch (privileges) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<PrivilegeResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'roleName': ?roleName,
      'roles': ?switch (roles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RoleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privileges: pulumi.decodeOptional(
        map['privileges'],
        (value) => pulumi.decodeObjectList(value, PrivilegeResponse.fromMap),
      ),
      roleName: pulumi.decodeOptional(map['roleName'], pulumi.decodeString),
      roles: pulumi.decodeOptional(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, RoleResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
