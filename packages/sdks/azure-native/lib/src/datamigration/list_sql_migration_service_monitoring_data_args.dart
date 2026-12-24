// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datamigration_list_sql_migration_service_monitoring_data_args_doc}
/// Arguments for listSqlMigrationServiceMonitoringData.
/// {@endtemplate}
/// {@macro pulumi_datamigration_list_sql_migration_service_monitoring_data_args_doc}
class const ListSqlMigrationServiceMonitoringDataArgs({
  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the SQL Migration Service.
  required final pulumi.Input<String> sqlMigrationServiceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sqlMigrationServiceName': sqlMigrationServiceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlMigrationServiceName: pulumi.decodeInput(
        map['sqlMigrationServiceName'],
        pulumi.decodeString,
      ),
    );
  }
}
