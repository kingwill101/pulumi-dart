// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datamigration_sql_migration_service_args_doc}
/// The set of arguments for SqlMigrationService.
/// {@endtemplate}
/// {@macro pulumi_datamigration_sql_migration_service_args_doc}
class const SqlMigrationServiceArgs({
  final pulumi.Input<String?>? location,

  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the SQL Migration Service.
  final pulumi.Input<String?>? sqlMigrationServiceName,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'sqlMigrationServiceName': ?sqlMigrationServiceName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlMigrationServiceName: pulumi.decodeOptionalInput(
        map['sqlMigrationServiceName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
