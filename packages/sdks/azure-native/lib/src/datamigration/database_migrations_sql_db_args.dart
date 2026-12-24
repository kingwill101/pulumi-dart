// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_migration_properties_sql_db.dart';

/// {@template pulumi_datamigration_database_migrations_sql_db_args_doc}
/// The set of arguments for DatabaseMigrationsSqlDb.
/// {@endtemplate}
/// {@macro pulumi_datamigration_database_migrations_sql_db_args_doc}
class const DatabaseMigrationsSqlDbArgs({
  /// Database Migration Resource properties for SQL database.
  final pulumi.Input<DatabaseMigrationPropertiesSqlDb?>? properties,

  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,
  required final pulumi.Input<String> sqlDbInstanceName,

  /// The name of the target database.
  final pulumi.Input<String?>? targetDbName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseMigrationPropertiesSqlDb,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sqlDbInstanceName': sqlDbInstanceName,
      'targetDbName': ?targetDbName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DatabaseMigrationPropertiesSqlDb.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlDbInstanceName: pulumi.decodeInput(
        map['sqlDbInstanceName'],
        pulumi.decodeString,
      ),
      targetDbName: pulumi.decodeOptionalInput(
        map['targetDbName'],
        pulumi.decodeString,
      ),
    );
  }
}
