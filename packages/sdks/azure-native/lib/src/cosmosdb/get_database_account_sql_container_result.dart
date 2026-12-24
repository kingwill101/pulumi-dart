// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conflict_resolution_policy_response.dart';
import 'container_partition_key_response.dart';
import 'indexing_policy_response.dart';
import 'unique_key_policy_response.dart';

/// Result data returned by getDatabaseAccountSqlContainer.
class const GetDatabaseAccountSqlContainerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The conflict resolution policy for the container.
  final ConflictResolutionPolicyResponse? conflictResolutionPolicy,

  /// Default time to live
  final int? defaultTtl,

  /// A system generated property representing the resource etag required for optimistic concurrency control.
  final String? etag,

  /// The unique resource identifier of the database account.
  final String? id,

  /// The configuration of the indexing policy. By default, the indexing is automatic for all document paths within the container
  final IndexingPolicyResponse? indexingPolicy,

  /// The location of the resource group to which the resource belongs.
  final String? location,

  /// The name of the database account.
  final String? name,

  /// The configuration of the partition key to be used for partitioning data into multiple partitions
  final ContainerPartitionKeyResponse? partitionKey,

  /// A system generated property. A unique identifier.
  final String? rid,

  /// Tags are a list of key-value pairs that describe the resource. These tags can be used in viewing and grouping this resource (across resource groups). A maximum of 15 tags can be provided for a resource. Each tag must have a key no greater than 128 characters and value no greater than 256 characters. For example, the default experience for a template type is set with "defaultExperience": "Cassandra". Current "defaultExperience" values also include "Table", "Graph", "DocumentDB", and "MongoDB".
  final Map<String, String>? tags,

  /// A system generated property that denotes the last updated timestamp of the resource.
  final dynamic ts,

  /// The type of Azure resource.
  final String? type,

  /// The unique key policy configuration for specifying uniqueness constraints on documents in the collection in the Azure Cosmos DB service.
  final UniqueKeyPolicyResponse? uniqueKeyPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'conflictResolutionPolicy': ?conflictResolutionPolicy?.toMap(),
      'defaultTtl': ?defaultTtl,
      'etag': ?etag,
      'id': ?id,
      'indexingPolicy': ?indexingPolicy?.toMap(),
      'location': ?location,
      'name': ?name,
      'partitionKey': ?partitionKey?.toMap(),
      'rid': ?rid,
      'tags': ?tags,
      'ts': ?ts,
      'type': ?type,
      'uniqueKeyPolicy': ?uniqueKeyPolicy?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      conflictResolutionPolicy: pulumi.decodeNullableObject(
        map['conflictResolutionPolicy'],
        ConflictResolutionPolicyResponse.fromMap,
      ),
      defaultTtl: pulumi.decodeOptional(map['defaultTtl'], pulumi.decodeInt),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      indexingPolicy: pulumi.decodeNullableObject(
        map['indexingPolicy'],
        IndexingPolicyResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      partitionKey: pulumi.decodeNullableObject(
        map['partitionKey'],
        ContainerPartitionKeyResponse.fromMap,
      ),
      rid: pulumi.decodeOptional(map['rid'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ts: pulumi.decodeOptional(map['ts'], (value) => value),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      uniqueKeyPolicy: pulumi.decodeNullableObject(
        map['uniqueKeyPolicy'],
        UniqueKeyPolicyResponse.fromMap,
      ),
    );
  }
}
