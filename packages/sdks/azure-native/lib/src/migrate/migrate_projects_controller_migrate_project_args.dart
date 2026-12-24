// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_project_properties.dart';

/// {@template pulumi_migrate_migrate_projects_controller_migrate_project_args_doc}
/// The set of arguments for MigrateProjectsControllerMigrateProject.
/// {@endtemplate}
/// {@macro pulumi_migrate_migrate_projects_controller_migrate_project_args_doc}
class const MigrateProjectsControllerMigrateProjectArgs({
  /// For optimistic concurrency control.
  final pulumi.Input<String?>? eTag,

  /// Azure location in which project is created.
  final pulumi.Input<String?>? location,

  /// Migrate project name.
  final pulumi.Input<String?>? migrateProjectName,

  /// Properties of a migrate project.
  final pulumi.Input<MigrateProjectProperties?>? properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'location': ?location,
      'migrateProjectName': ?migrateProjectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            MigrateProjectProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      migrateProjectName: pulumi.decodeOptionalInput(
        map['migrateProjectName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        MigrateProjectProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
