// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conflict_resolution_policy_response.dart';
import 'container_partition_key_gremlin_resource_gremlin_graph_response.dart';
import 'indexing_policy_gremlin_resource_gremlin_graph_response.dart';
import 'resource_restore_parameters_response.dart';
import 'unique_key_policy_response.dart';

class const GremlinGraphGetPropertiesResponseResource({
  /// Analytical TTL.
  final pulumi.Input<double?>? analyticalStorageTtl,

  /// The conflict resolution policy for the graph.
  final pulumi.Input<ConflictResolutionPolicyResponse?>?
  conflictResolutionPolicy,

  /// Enum to indicate the mode of resource creation.
  final pulumi.Input<String?>? createMode,

  /// Default time to live
  final pulumi.Input<int?>? defaultTtl,

  /// A system generated property representing the resource etag required for optimistic concurrency control.
  required final pulumi.Input<String> etag,

  /// Name of the Cosmos DB Gremlin graph
  required final pulumi.Input<String> id,

  /// The configuration of the indexing policy. By default, the indexing is automatic for all document paths within the graph
  final pulumi.Input<IndexingPolicyGremlinResourceGremlinGraphResponse?>?
  indexingPolicy,

  /// The configuration of the partition key to be used for partitioning data into multiple partitions
  final pulumi.Input<ContainerPartitionKeyGremlinResourceGremlinGraphResponse?>?
  partitionKey,

  /// Parameters to indicate the information about the restore
  final pulumi.Input<ResourceRestoreParametersResponse?>? restoreParameters,

  /// A system generated property. A unique identifier.
  required final pulumi.Input<String> rid,

  /// A system generated property that denotes the last updated timestamp of the resource.
  required final pulumi.Input<double> ts,

  /// The unique key policy configuration for specifying uniqueness constraints on documents in the collection in the Azure Cosmos DB service.
  final pulumi.Input<UniqueKeyPolicyResponse?>? uniqueKeyPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticalStorageTtl': ?analyticalStorageTtl,
      'conflictResolutionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConflictResolutionPolicyResponse,
            Map<String, dynamic>
          >(conflictResolutionPolicy, (value) => value.toMap()),
      'createMode': ?createMode,
      'defaultTtl': ?defaultTtl,
      'etag': etag,
      'id': id,
      'indexingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            IndexingPolicyGremlinResourceGremlinGraphResponse,
            Map<String, dynamic>
          >(indexingPolicy, (value) => value.toMap()),
      'partitionKey':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerPartitionKeyGremlinResourceGremlinGraphResponse,
            Map<String, dynamic>
          >(partitionKey, (value) => value.toMap()),
      'restoreParameters':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRestoreParametersResponse,
            Map<String, dynamic>
          >(restoreParameters, (value) => value.toMap()),
      'rid': rid,
      'ts': ts,
      'uniqueKeyPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            UniqueKeyPolicyResponse,
            Map<String, dynamic>
          >(uniqueKeyPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticalStorageTtl: pulumi.decodeOptionalInput(
        map['analyticalStorageTtl'],
        pulumi.decodeNumber,
      ),
      conflictResolutionPolicy: pulumi.decodeOptionalObjectInput(
        map['conflictResolutionPolicy'],
        ConflictResolutionPolicyResponse.fromMap,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        pulumi.decodeString,
      ),
      defaultTtl: pulumi.decodeOptionalInput(
        map['defaultTtl'],
        pulumi.decodeInt,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      indexingPolicy: pulumi.decodeOptionalObjectInput(
        map['indexingPolicy'],
        IndexingPolicyGremlinResourceGremlinGraphResponse.fromMap,
      ),
      partitionKey: pulumi.decodeOptionalObjectInput(
        map['partitionKey'],
        ContainerPartitionKeyGremlinResourceGremlinGraphResponse.fromMap,
      ),
      restoreParameters: pulumi.decodeOptionalObjectInput(
        map['restoreParameters'],
        ResourceRestoreParametersResponse.fromMap,
      ),
      rid: pulumi.decodeInput(map['rid'], pulumi.decodeString),
      ts: pulumi.decodeInput(map['ts'], pulumi.decodeNumber),
      uniqueKeyPolicy: pulumi.decodeOptionalObjectInput(
        map['uniqueKeyPolicy'],
        UniqueKeyPolicyResponse.fromMap,
      ),
    );
  }
}
