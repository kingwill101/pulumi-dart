// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_migration_properties_sql_mi.dart';

/// {@template pulumi_datamigration_database_migrations_sql_mi_args_doc}
/// The set of arguments for DatabaseMigrationsSqlMi.
/// {@endtemplate}
/// {@macro pulumi_datamigration_database_migrations_sql_mi_args_doc}
class const DatabaseMigrationsSqlMiArgs({
  required final pulumi.Input<String> managedInstanceName,

  /// Database Migration Resource properties for SQL Managed Instance.
  final pulumi.Input<DatabaseMigrationPropertiesSqlMi?>? properties,

  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the target database.
  final pulumi.Input<String?>? targetDbName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedInstanceName': managedInstanceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseMigrationPropertiesSqlMi,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'targetDbName': ?targetDbName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DatabaseMigrationPropertiesSqlMi.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetDbName: pulumi.decodeOptionalInput(
        map['targetDbName'],
        pulumi.decodeString,
      ),
    );
  }
}
