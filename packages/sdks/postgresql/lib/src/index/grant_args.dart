// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_grant_grant_args_doc}
/// The set of arguments for Grant.
/// {@endtemplate}
/// {@macro pulumi_index_grant_grant_args_doc}
class const GrantArgs({
  /// The columns upon which to grant the privileges. Required when `objectType` is `column`. You cannot specify this option if the `objectType` is not `column`.
  final pulumi.Input<List<String>?>? columns,

  /// The database to grant privileges on for this role.
  required final pulumi.Input<String> database,

  /// The PostgreSQL object type to grant the privileges on (one of: database, schema, table, sequence, function, procedure, routine, foreign_data_wrapper, foreign_server, column).
  required final pulumi.Input<String> objectType,

  /// The objects upon which to grant the privileges. An empty list (the default) means to grant permissions on *all* objects of the specified type. You cannot specify this option if the `objectType` is `database` or `schema`. When `objectType` is `column`, only one value is allowed.
  final pulumi.Input<List<String>?>? objects,

  /// The list of privileges to grant. There are different kinds of privileges: SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER, CREATE, CONNECT, TEMPORARY, EXECUTE, and USAGE. An empty list could be provided to revoke all privileges for this role.
  required final pulumi.Input<List<String>> privileges,

  /// The name of the role to grant privileges on, Set it to "public" for all roles.
  required final pulumi.Input<String> role,

  /// The database schema to grant privileges on for this role (Required except if objectType is "database")
  final pulumi.Input<String?>? schema,

  /// Whether the recipient of these privileges can grant the same privileges to others. Defaults to false.
  final pulumi.Input<bool?>? withGrantOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns': ?columns,
      'database': database,
      'objectType': objectType,
      'objects': ?objects,
      'privileges': privileges,
      'role': role,
      'schema': ?schema,
      'withGrantOption': ?withGrantOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      objects: pulumi.decodeOptionalInput(
        map['objects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privileges: pulumi.decodeInput(
        map['privileges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      withGrantOption: pulumi.decodeOptionalInput(
        map['withGrantOption'],
        pulumi.decodeBool,
      ),
    );
  }
}
