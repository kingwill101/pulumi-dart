// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_grant_grant_args_doc}
/// The set of arguments for Grant.
/// {@endtemplate}
/// {@macro pulumi_index_grant_grant_args_doc}
class const GrantArgs({
  /// The database to grant privileges on.
  required final pulumi.Input<String> database,

  /// Whether to also give the user privileges to grant the same privileges to other users.
  final pulumi.Input<bool?>? grant,

  /// The source host of the user. Defaults to "localhost". Conflicts with `role`.
  final pulumi.Input<String?>? host,

  /// A list of privileges to grant to the user. Refer to a list of privileges (such as [here](https://dev.mysql.com/doc/refman/5.5/en/grant.html)) for applicable privileges. Conflicts with `roles`.
  final pulumi.Input<List<String>?>? privileges,

  /// The role to grant `privileges` to. Conflicts with `user` and `host`.
  final pulumi.Input<String?>? role,

  /// A list of rols to grant to the user. Conflicts with `privileges`.
  final pulumi.Input<List<String>?>? roles,

  /// Which table to grant `privileges` on. Defaults to `*`, which is all tables.
  final pulumi.Input<String?>? table,

  /// An TLS-Option for the `GRANT` statement. The value is suffixed to `REQUIRE`. A value of 'SSL' will generate a `GRANT ... REQUIRE SSL` statement. See the [MYSQL `GRANT` documentation](https://dev.mysql.com/doc/refman/5.7/en/grant.html) for more. Ignored if MySQL version is under 5.7.0.
  final pulumi.Input<String?>? tlsOption,

  /// The name of the user. Conflicts with `role`.
  final pulumi.Input<String?>? user,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'grant': ?grant,
      'host': ?host,
      'privileges': ?privileges,
      'role': ?role,
      'roles': ?roles,
      'table': ?table,
      'tlsOption': ?tlsOption,
      'user': ?user,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      grant: pulumi.decodeOptionalInput(map['grant'], pulumi.decodeBool),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      privileges: pulumi.decodeOptionalInput(
        map['privileges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      roles: pulumi.decodeOptionalInput(
        map['roles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      table: pulumi.decodeOptionalInput(map['table'], pulumi.decodeString),
      tlsOption: pulumi.decodeOptionalInput(
        map['tlsOption'],
        pulumi.decodeString,
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
    );
  }
}
