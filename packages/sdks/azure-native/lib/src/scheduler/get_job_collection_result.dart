// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_collection_properties_response.dart';

/// Result data returned by getJobCollection.
class const GetJobCollectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets the job collection resource identifier.
  final String? id,

  /// Gets or sets the storage account location.
  final String? location,

  /// Gets or sets the job collection resource name.
  final String? name,

  /// Gets or sets the job collection properties.
  final JobCollectionPropertiesResponse? properties,

  /// Gets or sets the tags.
  final Map<String, String>? tags,

  /// Gets the job collection resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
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
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeNullableObject(
        map['properties'],
        JobCollectionPropertiesResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
