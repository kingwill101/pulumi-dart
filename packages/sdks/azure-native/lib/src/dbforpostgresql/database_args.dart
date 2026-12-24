// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_database_args_doc}
/// The set of arguments for Database.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_database_args_doc}
class const DatabaseArgs({
  /// Character set of the database.
  final pulumi.Input<String?>? charset,

  /// Collation of the database.
  final pulumi.Input<String?>? collation,

  /// Name of the database (case-sensitive). Exact database names can be retrieved by getting the list of all existing databases in a server.
  final pulumi.Input<String?>? databaseName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'charset': ?charset,
      'collation': ?collation,
      'databaseName': ?databaseName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      charset: pulumi.decodeOptionalInput(map['charset'], pulumi.decodeString),
      collation: pulumi.decodeOptionalInput(
        map['collation'],
        pulumi.decodeString,
      ),
      databaseName: pulumi.decodeOptionalInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
