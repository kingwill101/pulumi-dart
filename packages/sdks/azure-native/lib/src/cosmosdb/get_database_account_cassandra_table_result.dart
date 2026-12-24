// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cassandra_schema_response.dart';

/// Result data returned by getDatabaseAccountCassandraTable.
class const GetDatabaseAccountCassandraTableResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Time to live of the Cosmos DB Cassandra table
  final int? defaultTtl,

  /// The unique resource identifier of the database account.
  final String? id,

  /// The location of the resource group to which the resource belongs.
  final String? location,

  /// The name of the database account.
  final String? name,

  /// Schema of the Cosmos DB Cassandra table
  final CassandraSchemaResponse? schema,

  /// Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  final Map<String, String>? tags,

  /// The type of Azure resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'defaultTtl': ?defaultTtl,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'schema': ?schema?.toMap(),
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
      defaultTtl: pulumi.decodeOptional(map['defaultTtl'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      schema: pulumi.decodeNullableObject(
        map['schema'],
        CassandraSchemaResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
