// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_keyspace_get_properties_response_options.dart';
import 'cassandra_keyspace_get_properties_response_resource.dart';

/// Result data returned by getCassandraResourceCassandraKeyspace.
class const GetCassandraResourceCassandraKeyspaceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The unique resource identifier of the ARM resource.
  final String? id,

  /// The location of the resource group to which the resource belongs.
  final String? location,

  /// The name of the ARM resource.
  final String? name,
  final CassandraKeyspaceGetPropertiesResponseOptions? options,
  final CassandraKeyspaceGetPropertiesResponseResource? resource,

  /// Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  final Map<String, String>? tags,

  /// The type of Azure resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'options': ?options?.toMap(),
      'resource': ?resource?.toMap(),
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
      options: pulumi.decodeNullableObject(
        map['options'],
        CassandraKeyspaceGetPropertiesResponseOptions.fromMap,
      ),
      resource: pulumi.decodeNullableObject(
        map['resource'],
        CassandraKeyspaceGetPropertiesResponseResource.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
