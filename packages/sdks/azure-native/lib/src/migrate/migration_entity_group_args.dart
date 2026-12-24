// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_entity_group_properties.dart';

/// {@template pulumi_migrate_migration_entity_group_args_doc}
/// The set of arguments for MigrationEntityGroup.
/// {@endtemplate}
/// {@macro pulumi_migrate_migration_entity_group_args_doc}
class const MigrationEntityGroupArgs({
  /// Migration Entity Group ARM name
  final pulumi.Input<String?>? migrationEntityGroupName,

  /// Migrate Project Name
  required final pulumi.Input<String> projectName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<MigrationEntityGroupProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationEntityGroupName': ?migrationEntityGroupName,
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationEntityGroupProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationEntityGroupName: pulumi.decodeOptionalInput(
        map['migrationEntityGroupName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        MigrationEntityGroupProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
