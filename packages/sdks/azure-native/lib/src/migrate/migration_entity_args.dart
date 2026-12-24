// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_entity_properties.dart';

/// {@template pulumi_migrate_migration_entity_args_doc}
/// The set of arguments for MigrationEntity.
/// {@endtemplate}
/// {@macro pulumi_migrate_migration_entity_args_doc}
class const MigrationEntityArgs({
  /// Migration Entity ARM name
  final pulumi.Input<String?>? migrationEntityName,

  /// Migrate Project Name
  required final pulumi.Input<String> projectName,

  /// The resource-specific properties for this resource.
  final pulumi.Input<MigrationEntityProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'migrationEntityName': ?migrationEntityName,
      'projectName': projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationEntityProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      migrationEntityName: pulumi.decodeOptionalInput(
        map['migrationEntityName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        MigrationEntityProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
