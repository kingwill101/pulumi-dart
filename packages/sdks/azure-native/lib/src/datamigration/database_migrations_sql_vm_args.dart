// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_migration_properties_sql_vm.dart';

/// {@template pulumi_datamigration_database_migrations_sql_vm_args_doc}
/// The set of arguments for DatabaseMigrationsSqlVm.
/// {@endtemplate}
/// {@macro pulumi_datamigration_database_migrations_sql_vm_args_doc}
class const DatabaseMigrationsSqlVmArgs({
  /// Database Migration Resource properties for SQL Virtual Machine.
  final pulumi.Input<DatabaseMigrationPropertiesSqlVm?>? properties,

  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,
  required final pulumi.Input<String> sqlVirtualMachineName,

  /// The name of the target database.
  final pulumi.Input<String?>? targetDbName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseMigrationPropertiesSqlVm,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'sqlVirtualMachineName': sqlVirtualMachineName,
      'targetDbName': ?targetDbName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        DatabaseMigrationPropertiesSqlVm.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlVirtualMachineName: pulumi.decodeInput(
        map['sqlVirtualMachineName'],
        pulumi.decodeString,
      ),
      targetDbName: pulumi.decodeOptionalInput(
        map['targetDbName'],
        pulumi.decodeString,
      ),
    );
  }
}
