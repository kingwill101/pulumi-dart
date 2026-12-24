// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_migration_entity_group_args_doc}
/// Arguments for getMigrationEntityGroup.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_migration_entity_group_args_doc}
class const GetMigrationEntityGroupArgs({
  /// Migration Entity Group ARM name
  required final pulumi.Input<String> migrationEntityGroupName,

  /// Migrate Project Name
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationEntityGroupName': migrationEntityGroupName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationEntityGroupName: pulumi.decodeInput(
        map['migrationEntityGroupName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
