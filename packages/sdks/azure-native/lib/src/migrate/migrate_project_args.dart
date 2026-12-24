// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_project_properties.dart';
import 'migrate_project_tags.dart';

/// {@template pulumi_migrate_migrate_project_args_doc}
/// The set of arguments for MigrateProject.
/// {@endtemplate}
/// {@macro pulumi_migrate_migrate_project_args_doc}
class const MigrateProjectArgs({
  /// Gets or sets the eTag for concurrency control.
  final pulumi.Input<String?>? eTag,

  /// Gets or sets the Azure location in which migrate project is created.
  final pulumi.Input<String?>? location,

  /// Name of the Azure Migrate project.
  final pulumi.Input<String?>? migrateProjectName,

  /// Gets or sets the nested properties.
  final pulumi.Input<MigrateProjectProperties?>? properties,

  /// Name of the Azure Resource Group that migrate project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the tags.
  final pulumi.Input<MigrateProjectTags?>? tags,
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
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            MigrateProjectTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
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
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        MigrateProjectTags.fromMap,
      ),
    );
  }
}
