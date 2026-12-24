// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_project_properties_response.dart';
import 'migrate_project_response_tags.dart';

/// Result data returned by getMigrateProject.
class const GetMigrateProjectResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the eTag for concurrency control.
  final String? eTag,

  /// Gets the relative URL to get this migrate project.
  final String? id,

  /// Gets or sets the Azure location in which migrate project is created.
  final String? location,

  /// Gets the name of the migrate project.
  final String? name,

  /// Gets or sets the nested properties.
  final MigrateProjectPropertiesResponse? properties,

  /// Gets or sets the tags.
  final MigrateProjectResponseTags? tags,

  /// Handled by resource provider. Type = Microsoft.Migrate/MigrateProject.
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
      'tags': ?tags?.toMap(),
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
        MigrateProjectPropertiesResponse.fromMap,
      ),
      tags: pulumi.decodeNullableObject(
        map['tags'],
        MigrateProjectResponseTags.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
