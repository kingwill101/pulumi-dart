// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datamigration_get_database_migrations_sql_db_args_doc}
/// Arguments for getDatabaseMigrationsSqlDb.
/// {@endtemplate}
/// {@macro pulumi_datamigration_get_database_migrations_sql_db_args_doc}
class const GetDatabaseMigrationsSqlDbArgs({
  /// Complete migration details be included in the response.
  final pulumi.Input<String?>? expand,

  /// Optional migration operation ID. If this is provided, then details of migration operation for that ID are retrieved. If not provided (default), then details related to most recent or current operation are retrieved.
  final pulumi.Input<String?>? migrationOperationId,

  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,
  required final pulumi.Input<String> sqlDbInstanceName,

  /// The name of the target database.
  required final pulumi.Input<String> targetDbName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'migrationOperationId': ?migrationOperationId,
      'resourceGroupName': resourceGroupName,
      'sqlDbInstanceName': sqlDbInstanceName,
      'targetDbName': targetDbName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      migrationOperationId: pulumi.decodeOptionalInput(
        map['migrationOperationId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlDbInstanceName: pulumi.decodeInput(
        map['sqlDbInstanceName'],
        pulumi.decodeString,
      ),
      targetDbName: pulumi.decodeInput(
        map['targetDbName'],
        pulumi.decodeString,
      ),
    );
  }
}
