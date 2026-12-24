// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_properties.dart';

/// {@template pulumi_migrate_project_args_doc}
/// The set of arguments for Project.
/// {@endtemplate}
/// {@macro pulumi_migrate_project_args_doc}
class const ProjectArgs({
  /// For optimistic concurrency control.
  final pulumi.Input<String?>? eTag,

  /// Azure location in which project is created.
  final pulumi.Input<String?>? location,

  /// Name of the Azure Migrate project.
  final pulumi.Input<String?>? projectName,

  /// Properties of the project.
  final pulumi.Input<ProjectProperties?>? properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,

  /// Tags provided by Azure Tagging service.
  final pulumi.Input<dynamic>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'location': ?location,
      'projectName': ?projectName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ProjectProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(map['tags'], (value) => value),
    );
  }
}
