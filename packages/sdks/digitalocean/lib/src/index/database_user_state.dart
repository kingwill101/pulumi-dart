// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_user_setting.dart';

/// Input properties used for looking up and filtering DatabaseUser resources.
class const DatabaseUserState({
  /// Access certificate for TLS client authentication. (Kafka only)
  final pulumi.Input<String?>? accessCert,

  /// Access key for TLS client authentication. (Kafka only)
  final pulumi.Input<String?>? accessKey,

  /// The ID of the original source database cluster.
  final pulumi.Input<String?>? clusterId,

  /// The authentication method to use for connections to the MySQL user account. The valid values are `mysqlNativePassword` or `cachingSha2Password` (this is the default).
  final pulumi.Input<String?>? mysqlAuthPlugin,

  /// The name for the database user.
  final pulumi.Input<String?>? name,

  /// Password for the database user.
  final pulumi.Input<String?>? password,

  /// Role for the database user. The value will be either "primary" or "normal".
  final pulumi.Input<String?>? role,

  /// Contains optional settings for the user.
  /// The `settings` block is documented below.
  final pulumi.Input<List<DatabaseUserSetting>?>? settings,

  /// When `true`, `password`, `accessCert`, and `accessKey` are not stored in state. MongoDB only returns the password at creation, so it cannot be read back later. Turning this on does not remove credentials from earlier state snapshots. Default: `false`
  final pulumi.Input<bool?>? skipCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessCert': ?accessCert,
      'accessKey': ?accessKey,
      'clusterId': ?clusterId,
      'mysqlAuthPlugin': ?mysqlAuthPlugin,
      'name': ?name,
      'password': ?password,
      'role': ?role,
      'settings':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseUserSetting>,
            List<Map<String, dynamic>>
          >(
            settings,
            (value) =>
                pulumi.Input.encodeList<
                  DatabaseUserSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'skipCredentials': ?skipCredentials,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessCert: pulumi.decodeOptionalInput(
        map['accessCert'],
        pulumi.decodeString,
      ),
      accessKey: pulumi.decodeOptionalInput(
        map['accessKey'],
        pulumi.decodeString,
      ),
      clusterId: pulumi.decodeOptionalInput(
        map['clusterId'],
        pulumi.decodeString,
      ),
      mysqlAuthPlugin: pulumi.decodeOptionalInput(
        map['mysqlAuthPlugin'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      settings: pulumi.decodeOptionalInput(
        map['settings'],
        (value) => pulumi.decodeObjectList(value, DatabaseUserSetting.fromMap),
      ),
      skipCredentials: pulumi.decodeOptionalInput(
        map['skipCredentials'],
        pulumi.decodeBool,
      ),
    );
  }
}
