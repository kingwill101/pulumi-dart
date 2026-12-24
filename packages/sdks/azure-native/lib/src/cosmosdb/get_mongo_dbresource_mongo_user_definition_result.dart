// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_response.dart';

/// Result data returned by getMongoDBResourceMongoUserDefinition.
class const GetMongoDBResourceMongoUserDefinitionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A custom definition for the USer Definition.
  final String? customData,

  /// The database name for which access is being granted for this User Definition.
  final String? databaseName,

  /// The unique resource identifier of the database account.
  final String? id,

  /// The Mongo Auth mechanism. For now, we only support auth mechanism SCRAM-SHA-256.
  final String? mechanisms,

  /// The name of the database account.
  final String? name,

  /// The password for User Definition. Response does not contain user password.
  final String? password,

  /// The set of roles inherited by the User Definition.
  final List<RoleResponse>? roles,

  /// The type of Azure resource.
  final String? type,

  /// The user name for User Definition.
  final String? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customData': ?customData,
      'databaseName': ?databaseName,
      'id': ?id,
      'mechanisms': ?mechanisms,
      'name': ?name,
      'password': ?password,
      'roles': ?switch (roles) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RoleResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'type': ?type,
      'userName': ?userName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customData: pulumi.decodeOptional(map['customData'], pulumi.decodeString),
      databaseName: pulumi.decodeOptional(
        map['databaseName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mechanisms: pulumi.decodeOptional(map['mechanisms'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      roles: pulumi.decodeOptional(
        map['roles'],
        (value) => pulumi.decodeObjectList(value, RoleResponse.fromMap),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userName: pulumi.decodeOptional(map['userName'], pulumi.decodeString),
    );
  }
}
