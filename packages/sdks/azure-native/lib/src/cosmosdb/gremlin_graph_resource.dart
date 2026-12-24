// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conflict_resolution_policy.dart';
import 'container_partition_key.dart';
import 'indexing_policy.dart';
import 'resource_restore_parameters.dart';
import 'unique_key_policy.dart';

/// Cosmos DB Gremlin graph resource object
class const GremlinGraphResource({
  /// Analytical TTL.
  final pulumi.Input<double?>? analyticalStorageTtl,

  /// The conflict resolution policy for the graph.
  final pulumi.Input<ConflictResolutionPolicy?>? conflictResolutionPolicy,

  /// Enum to indicate the mode of resource creation.
  final pulumi.Input<dynamic>? createMode,

  /// Default time to live
  final pulumi.Input<int?>? defaultTtl,

  /// Name of the Cosmos DB Gremlin graph
  required final pulumi.Input<String> id,

  /// The configuration of the indexing policy. By default, the indexing is automatic for all document paths within the graph
  final pulumi.Input<IndexingPolicy?>? indexingPolicy,

  /// The configuration of the partition key to be used for partitioning data into multiple partitions
  final pulumi.Input<ContainerPartitionKey?>? partitionKey,

  /// Parameters to indicate the information about the restore
  final pulumi.Input<ResourceRestoreParameters?>? restoreParameters,

  /// The unique key policy configuration for specifying uniqueness constraints on documents in the collection in the Azure Cosmos DB service.
  final pulumi.Input<UniqueKeyPolicy?>? uniqueKeyPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticalStorageTtl': ?analyticalStorageTtl,
      'conflictResolutionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConflictResolutionPolicy,
            Map<String, dynamic>
          >(conflictResolutionPolicy, (value) => value.toMap()),
      'createMode': ?createMode,
      'defaultTtl': ?defaultTtl,
      'id': id,
      'indexingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            IndexingPolicy,
            Map<String, dynamic>
          >(indexingPolicy, (value) => value.toMap()),
      'partitionKey':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerPartitionKey,
            Map<String, dynamic>
          >(partitionKey, (value) => value.toMap()),
      'restoreParameters':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceRestoreParameters,
            Map<String, dynamic>
          >(restoreParameters, (value) => value.toMap()),
      'uniqueKeyPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            UniqueKeyPolicy,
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
        ConflictResolutionPolicy.fromMap,
      ),
      createMode: pulumi.decodeOptionalInput(
        map['createMode'],
        (value) => value,
      ),
      defaultTtl: pulumi.decodeOptionalInput(
        map['defaultTtl'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      indexingPolicy: pulumi.decodeOptionalObjectInput(
        map['indexingPolicy'],
        IndexingPolicy.fromMap,
      ),
      partitionKey: pulumi.decodeOptionalObjectInput(
        map['partitionKey'],
        ContainerPartitionKey.fromMap,
      ),
      restoreParameters: pulumi.decodeOptionalObjectInput(
        map['restoreParameters'],
        ResourceRestoreParameters.fromMap,
      ),
      uniqueKeyPolicy: pulumi.decodeOptionalObjectInput(
        map['uniqueKeyPolicy'],
        UniqueKeyPolicy.fromMap,
      ),
    );
  }
}
