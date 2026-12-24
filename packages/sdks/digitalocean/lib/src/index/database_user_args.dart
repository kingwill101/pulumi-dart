// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_user_setting.dart';

/// {@template pulumi_index_database_user_database_user_args_doc}
/// The set of arguments for DatabaseUser.
/// {@endtemplate}
/// {@macro pulumi_index_database_user_database_user_args_doc}
class const DatabaseUserArgs({
  /// The ID of the original source database cluster.
  required final pulumi.Input<String> clusterId,

  /// The authentication method to use for connections to the MySQL user account. The valid values are `mysqlNativePassword` or `cachingSha2Password` (this is the default).
  final pulumi.Input<String?>? mysqlAuthPlugin,

  /// The name for the database user.
  final pulumi.Input<String?>? name,

  /// Contains optional settings for the user.
  /// The `settings` block is documented below.
  final pulumi.Input<List<DatabaseUserSetting>?>? settings,

  /// When `true`, `password`, `accessCert`, and `accessKey` are not stored in state. MongoDB only returns the password at creation, so it cannot be read back later. Turning this on does not remove credentials from earlier state snapshots. Default: `false`
  final pulumi.Input<bool?>? skipCredentials,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'mysqlAuthPlugin': ?mysqlAuthPlugin,
      'name': ?name,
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
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      mysqlAuthPlugin: pulumi.decodeOptionalInput(
        map['mysqlAuthPlugin'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
