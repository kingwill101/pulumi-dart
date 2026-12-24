// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_properties_response.dart';

/// Result data returned by getProject.
class const GetProjectResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// For optimistic concurrency control.
  final String? eTag,

  /// Path reference to this project /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Migrate/assessmentProjects/{projectName}
  final String? id,

  /// Azure location in which project is created.
  final String? location,

  /// Name of the project.
  final String? name,

  /// Properties of the project.
  final ProjectPropertiesResponse? properties,

  /// Tags provided by Azure Tagging service.
  final dynamic tags,

  /// Type of the object = [Microsoft.Migrate/assessmentProjects].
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
      'tags': ?tags,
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
        ProjectPropertiesResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(map['tags'], (value) => value),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
