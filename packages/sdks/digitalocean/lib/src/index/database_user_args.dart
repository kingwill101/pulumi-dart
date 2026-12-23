// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'database_user_setting.dart';

/// {@template pulumi_index_database_user_database_user_args_doc}
/// The set of arguments for DatabaseUser.
/// {@endtemplate}
/// {@macro pulumi_index_database_user_database_user_args_doc}
class DatabaseUserArgs {
  /// The ID of the original source database cluster.
  final pulumi.Input<String> clusterId;
  /// The authentication method to use for connections to the MySQL user account. The valid values are `mysqlNativePassword` or `cachingSha2Password` (this is the default).
  final pulumi.Input<String?>? mysqlAuthPlugin;
  /// The name for the database user.
  final pulumi.Input<String?>? name;
  /// Contains optional settings for the user.
  /// The `settings` block is documented below.
  final pulumi.Input<List<DatabaseUserSetting>?>? settings;
  /// When `true`, `password`, `accessCert`, and `accessKey` are not stored in state. MongoDB only returns the password at creation, so it cannot be read back later. Turning this on does not remove credentials from earlier state snapshots. Default: `false`
  final pulumi.Input<bool?>? skipCredentials;

  /// Creates a new [DatabaseUserArgs].
  /// [clusterId] The ID of the original source database cluster.
  /// [mysqlAuthPlugin] The authentication method to use for connections to the MySQL user account. The valid values are `mysqlNativePassword` or `cachingSha2Password` (this is the default).
  /// [name] The name for the database user.
  /// [settings] Contains optional settings for the user.
  /// [skipCredentials] When `true`, `password`, `accessCert`, and `accessKey` are not stored in state. MongoDB only returns the password at creation, so it cannot be read back later. Turning this on does not remove credentials from earlier state snapshots. Default: `false`
  const DatabaseUserArgs({
    required this.clusterId,
    this.mysqlAuthPlugin,
    this.name,
    this.settings,
    this.skipCredentials,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'mysqlAuthPlugin': ?mysqlAuthPlugin,
      'name': ?name,
      'settings': ?pulumi.Input.mapOptionalInputValue<List<DatabaseUserSetting>, List<Map<String, dynamic>>>(settings, (value) => pulumi.Input.encodeList<DatabaseUserSetting, Map<String, dynamic>>(value, (value) => value.toMap())),
      'skipCredentials': ?skipCredentials,
    };
  }

  factory DatabaseUserArgs.fromMap(Map<String, dynamic> map) {
    return DatabaseUserArgs(
      clusterId: pulumi.Input.fromValue(map['clusterId'] as String),
      mysqlAuthPlugin: (() { final guardedValue = map['mysqlAuthPlugin']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      name: (() { final guardedValue = map['name']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      settings: (() { final guardedValue = map['settings']; if (guardedValue == null) return null; return pulumi.Input.fromValue(pulumi.Input.decodeList<DatabaseUserSetting>(guardedValue, (value) => DatabaseUserSetting.fromMap((value as Map).cast<String, dynamic>()))); })(),
      skipCredentials: (() { final guardedValue = map['skipCredentials']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as bool); })(),
    );
  }
}
