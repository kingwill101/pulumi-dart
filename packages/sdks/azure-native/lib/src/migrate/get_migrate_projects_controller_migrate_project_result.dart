// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_project_properties_migrate_projects_controller_migrate_project_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMigrateProjectsControllerMigrateProject.
class const GetMigrateProjectsControllerMigrateProjectResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// For optimistic concurrency control.
  final String? eTag,

  /// Path reference to this project /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Migrate/migrateProjects/{projectName}
  final String? id,

  /// Azure location in which project is created.
  final String? location,

  /// Name of the project.
  final String? name,

  /// Properties of a migrate project.
  final MigrateProjectPropertiesMigrateProjectsControllerMigrateProjectResponse?
  properties,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Type of the object = [Microsoft.Migrate/migrateProjects].
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'eTag': ?eTag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'properties': ?properties?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        MigrateProjectPropertiesMigrateProjectsControllerMigrateProjectResponse
            .fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
