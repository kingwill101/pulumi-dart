// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_default_privileges_default_privileges_args_doc}
/// The set of arguments for DefaultPrivileges.
/// {@endtemplate}
/// {@macro pulumi_index_default_privileges_default_privileges_args_doc}
class const DefaultPrivilegesArgs({
  /// The database to grant default privileges for this role.
  required final pulumi.Input<String> database,

  /// The PostgreSQL object type to set the default privileges on (one of: table, sequence, function, routine, type, schema).
  required final pulumi.Input<String> objectType,

  /// Specifies the role that creates objects for which the default privileges will be applied.
  required final pulumi.Input<String> owner,

  /// List of privileges (e.g., SELECT, INSERT, UPDATE, DELETE) to grant on new objects created by the owner. An empty list could be provided to revoke all default privileges for this role.
  required final pulumi.Input<List<String>> privileges,

  /// The role that will automatically be granted the specified privileges on new objects created by the owner.
  required final pulumi.Input<String> role,

  /// The database schema to set default privileges for this role.
  final pulumi.Input<String?>? schema,

  /// Permit the grant recipient to grant it to others
  final pulumi.Input<bool?>? withGrantOption,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'database': database,
      'objectType': objectType,
      'owner': owner,
      'privileges': privileges,
      'role': role,
      'schema': ?schema,
      'withGrantOption': ?withGrantOption,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      database: pulumi.decodeInput(map['database'], pulumi.decodeString),
      objectType: pulumi.decodeInput(map['objectType'], pulumi.decodeString),
      owner: pulumi.decodeInput(map['owner'], pulumi.decodeString),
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
