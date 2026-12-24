// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_database_user_setting.dart';

/// Result data returned by getDatabaseUser.
class const GetDatabaseUserResult({
  /// Access certificate for TLS client authentication. (Kafka only)
  final String? accessCert,

  /// Access key for TLS client authentication. (Kafka only)
  final String? accessKey,
  final String? clusterId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The authentication method of the MySQL user. The value will be `mysqlNativePassword` or `cachingSha2Password`.
  final String? mysqlAuthPlugin,
  final String? name,

  /// The password of the database user. This will not be set for MongoDB users.
  final String? password,

  /// The role of the database user. The value will be either `primary` or `normal`.
  final String? role,
  final List<GetDatabaseUserSetting>? settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessCert': ?accessCert,
      'accessKey': ?accessKey,
      'clusterId': ?clusterId,
      'id': ?id,
      'mysqlAuthPlugin': ?mysqlAuthPlugin,
      'name': ?name,
      'password': ?password,
      'role': ?role,
      'settings': ?switch (settings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDatabaseUserSetting, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessCert: pulumi.decodeOptional(map['accessCert'], pulumi.decodeString),
      accessKey: pulumi.decodeOptional(map['accessKey'], pulumi.decodeString),
      clusterId: pulumi.decodeOptional(map['clusterId'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      mysqlAuthPlugin: pulumi.decodeOptional(
        map['mysqlAuthPlugin'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptional(map['password'], pulumi.decodeString),
      role: pulumi.decodeOptional(map['role'], pulumi.decodeString),
      settings: pulumi.decodeOptional(
        map['settings'],
        (value) =>
            pulumi.decodeObjectList(value, GetDatabaseUserSetting.fromMap),
      ),
    );
  }
}
