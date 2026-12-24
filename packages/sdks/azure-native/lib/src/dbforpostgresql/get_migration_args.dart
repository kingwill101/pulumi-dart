// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dbforpostgresql_get_migration_args_doc}
/// Arguments for getMigration.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_get_migration_args_doc}
class const GetMigrationArgs({
  /// Name of migration.
  required final pulumi.Input<String> migrationName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationName': migrationName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationName: pulumi.decodeInput(
        map['migrationName'],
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
