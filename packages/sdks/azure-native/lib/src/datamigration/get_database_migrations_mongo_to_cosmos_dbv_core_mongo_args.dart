// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datamigration_get_database_migrations_mongo_to_cosmos_dbv_core_mongo_args_doc}
/// Arguments for getDatabaseMigrationsMongoToCosmosDbvCoreMongo.
/// {@endtemplate}
/// {@macro pulumi_datamigration_get_database_migrations_mongo_to_cosmos_dbv_core_mongo_args_doc}
class const GetDatabaseMigrationsMongoToCosmosDbvCoreMongoArgs({
  /// Name of the migration.
  required final pulumi.Input<String> migrationName,

  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the target resource/account.
  required final pulumi.Input<String> targetResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationName': migrationName,
      'resourceGroupName': resourceGroupName,
      'targetResourceName': targetResourceName,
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
      targetResourceName: pulumi.decodeInput(
        map['targetResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
