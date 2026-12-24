// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datamigration_get_migration_service_args_doc}
/// Arguments for getMigrationService.
/// {@endtemplate}
/// {@macro pulumi_datamigration_get_migration_service_args_doc}
class const GetMigrationServiceArgs({
  /// Name of the Migration Service.
  required final pulumi.Input<String> migrationServiceName,

  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationServiceName': migrationServiceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationServiceName: pulumi.decodeInput(
        map['migrationServiceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
