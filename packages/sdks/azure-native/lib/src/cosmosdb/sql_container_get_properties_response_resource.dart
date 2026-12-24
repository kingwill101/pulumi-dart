// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'client_encryption_policy_response.dart';
import 'computed_property_response.dart';
import 'conflict_resolution_policy_response.dart';
import 'container_partition_key_sql_resource_sql_container_response.dart';
import 'full_text_policy_response.dart';
import 'indexing_policy_sql_resource_sql_container_response.dart';
import 'resource_restore_parameters_response.dart';
import 'unique_key_policy_response.dart';
import 'vector_embedding_policy_response.dart';

class const SqlContainerGetPropertiesResponseResource({
  /// Analytical TTL.
  final pulumi.Input<double?>? analyticalStorageTtl,

  /// The client encryption policy for the container.
  final pulumi.Input<ClientEncryptionPolicyResponse?>? clientEncryptionPolicy,

  /// List of computed properties
  final pulumi.Input<List<ComputedPropertyResponse>?>? computedProperties,

  /// The conflict resolution policy for the container.
  final pulumi.Input<ConflictResolutionPolicyResponse?>?
  conflictResolutionPolicy,

  /// Enum to indicate the mode of resource creation.
  final pulumi.Input<String?>? createMode,

  /// Default time to live
  final pulumi.Input<int?>? defaultTtl,

  /// A system generated property representing the resource etag required for optimistic concurrency control.
  required final pulumi.Input<String> etag,

  /// The FullText policy for the container.
  final pulumi.Input<FullTextPolicyResponse?>? fullTextPolicy,

  /// Name of the Cosmos DB SQL container
  required final pulumi.Input<String> id,

  /// The configuration of the indexing policy. By default, the indexing is automatic for all document paths within the container
  final pulumi.Input<IndexingPolicySqlResourceSqlContainerResponse?>?
  indexingPolicy,

  /// The configuration of the partition key to be used for partitioning data into multiple partitions
  final pulumi.Input<ContainerPartitionKeySqlResourceSqlContainerResponse?>?
  partitionKey,

  /// Parameters to indicate the information about the restore
  final pulumi.Input<ResourceRestoreParametersResponse?>? restoreParameters,

  /// A system generated property. A unique identifier.
  required final pulumi.Input<String> rid,

  /// A system generated property that denotes the last updated timestamp of the resource.
  required final pulumi.Input<double> ts,

  /// The unique key policy configuration for specifying uniqueness constraints on documents in the collection in the Azure Cosmos DB service.
  final pulumi.Input<UniqueKeyPolicyResponse?>? uniqueKeyPolicy,

  /// The vector embedding policy for the container.
  final pulumi.Input<VectorEmbeddingPolicyResponse?>? vectorEmbeddingPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyticalStorageTtl': ?analyticalStorageTtl,
      'clientEncryptionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClientEncryptionPolicyResponse,
            Map<String, dynamic>
          >(clientEncryptionPolicy, (value) => value.toMap()),
      'computedProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<ComputedPropertyResponse>,
            List<Map<String, dynamic>>
          >(
            computedProperties,
            (value) =>
                pulumi.Input.encodeList<
                  ComputedPropertyResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'conflictResolutionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ConflictResolutionPolicyResponse,
            Map<String, dynamic>
          >(conflictResolutionPolicy, (value) => value.toMap()),
      'createMode': ?createMode,
      'defaultTtl': ?defaultTtl,
      'etag': etag,
      'fullTextPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            FullTextPolicyResponse,
            Map<String, dynamic>
          >(fullTextPolicy, (value) => value.toMap()),
      'id': id,
      'indexingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            IndexingPolicySqlResourceSqlContainerResponse,
            Map<String, dynamic>
          >(indexingPolicy, (value) => value.toMap()),
      'partitionKey':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerPartitionKeySqlResourceSqlContainerResponse,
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
      'vectorEmbeddingPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            VectorEmbeddingPolicyResponse,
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
        ClientEncryptionPolicyResponse.fromMap,
      ),
      computedProperties: pulumi.decodeOptionalInput(
        map['computedProperties'],
        (value) =>
            pulumi.decodeObjectList(value, ComputedPropertyResponse.fromMap),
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
      fullTextPolicy: pulumi.decodeOptionalObjectInput(
        map['fullTextPolicy'],
        FullTextPolicyResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      indexingPolicy: pulumi.decodeOptionalObjectInput(
        map['indexingPolicy'],
        IndexingPolicySqlResourceSqlContainerResponse.fromMap,
      ),
      partitionKey: pulumi.decodeOptionalObjectInput(
        map['partitionKey'],
        ContainerPartitionKeySqlResourceSqlContainerResponse.fromMap,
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
      vectorEmbeddingPolicy: pulumi.decodeOptionalObjectInput(
        map['vectorEmbeddingPolicy'],
        VectorEmbeddingPolicyResponse.fromMap,
      ),
    );
  }
}
