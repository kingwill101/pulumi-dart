// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_encryption_policy.dart';
import 'computed_property.dart';
import 'conflict_resolution_policy.dart';
import 'container_partition_key.dart';
import 'full_text_policy.dart';
import 'indexing_policy.dart';
import 'resource_restore_parameters.dart';
import 'unique_key_policy.dart';
import 'vector_embedding_policy.dart';

/// Cosmos DB SQL container resource object
class const SqlContainerResource({
  /// Analytical TTL.
  final pulumi.Input<double?>? analyticalStorageTtl,

  /// The client encryption policy for the container.
  final pulumi.Input<ClientEncryptionPolicy?>? clientEncryptionPolicy,

  /// List of computed properties
  final pulumi.Input<List<ComputedProperty>?>? computedProperties,

  /// The conflict resolution policy for the container.
  final pulumi.Input<ConflictResolutionPolicy?>? conflictResolutionPolicy,

  /// Enum to indicate the mode of resource creation.
  final pulumi.Input<dynamic>? createMode,

  /// Default time to live
  final pulumi.Input<int?>? defaultTtl,

  /// The FullText policy for the container.
  final pulumi.Input<FullTextPolicy?>? fullTextPolicy,

  /// Name of the Cosmos DB SQL container
  required final pulumi.Input<String> id,

  /// The configuration of the indexing policy. By default, the indexing is automatic for all document paths within the container
  final pulumi.Input<IndexingPolicy?>? indexingPolicy,

  /// The configuration of the partition key to be used for partitioning data into multiple partitions
  final pulumi.Input<ContainerPartitionKey?>? partitionKey,

  /// Parameters to indicate the information about the restore
  final pulumi.Input<ResourceRestoreParameters?>? restoreParameters,

  /// The unique key policy configuration for specifying uniqueness constraints on documents in the collection in the Azure Cosmos DB service.
  final pulumi.Input<UniqueKeyPolicy?>? uniqueKeyPolicy,

  /// The vector embedding policy for the container.
  final pulumi.Input<VectorEmbeddingPolicy?>? vectorEmbeddingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticalStorageTtl': ?analyticalStorageTtl,
      'clientEncryptionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClientEncryptionPolicy,
            Map<String, dynamic>
          >(clientEncryptionPolicy, (value) => value.toMap()),
      'computedProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<ComputedProperty>,
            List<Map<String, dynamic>>
          >(
            computedProperties,
            (value) =>
                pulumi.Input.encodeList<ComputedProperty, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'conflictResolutionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConflictResolutionPolicy,
            Map<String, dynamic>
          >(conflictResolutionPolicy, (value) => value.toMap()),
      'createMode': ?createMode,
      'defaultTtl': ?defaultTtl,
      'fullTextPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            FullTextPolicy,
            Map<String, dynamic>
          >(fullTextPolicy, (value) => value.toMap()),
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
      'vectorEmbeddingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VectorEmbeddingPolicy,
            Map<String, dynamic>
          >(vectorEmbeddingPolicy, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyticalStorageTtl: pulumi.decodeOptionalInput(
        map['analyticalStorageTtl'],
        pulumi.decodeNumber,
      ),
      clientEncryptionPolicy: pulumi.decodeOptionalObjectInput(
        map['clientEncryptionPolicy'],
        ClientEncryptionPolicy.fromMap,
      ),
      computedProperties: pulumi.decodeOptionalInput(
        map['computedProperties'],
        (value) => pulumi.decodeObjectList(value, ComputedProperty.fromMap),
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
      fullTextPolicy: pulumi.decodeOptionalObjectInput(
        map['fullTextPolicy'],
        FullTextPolicy.fromMap,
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
      vectorEmbeddingPolicy: pulumi.decodeOptionalObjectInput(
        map['vectorEmbeddingPolicy'],
        VectorEmbeddingPolicy.fromMap,
      ),
    );
  }
}
