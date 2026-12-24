// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'immutability_policy_properties_response.dart';
import 'immutable_storage_with_versioning_response.dart';
import 'legal_hold_properties_response.dart';

/// Result data returned by getBlobContainer.
class const GetBlobContainerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Default the container to use specified encryption scope for all writes.
  final String? defaultEncryptionScope,

  /// Indicates whether the blob container was deleted.
  final bool? deleted,

  /// Blob container deletion time.
  final String? deletedTime,

  /// Block override of encryption scope from the container default.
  final bool? denyEncryptionScopeOverride,

  /// Enable NFSv3 all squash on blob container.
  final bool? enableNfsV3AllSquash,

  /// Enable NFSv3 root squash on blob container.
  final bool? enableNfsV3RootSquash,

  /// Resource Etag.
  final String? etag,

  /// The hasImmutabilityPolicy public property is set to true by SRP if ImmutabilityPolicy has been created for this container. The hasImmutabilityPolicy public property is set to false by SRP if ImmutabilityPolicy has not been created for this container.
  final bool? hasImmutabilityPolicy,

  /// The hasLegalHold public property is set to true by SRP if there are at least one existing tag. The hasLegalHold public property is set to false by SRP if all existing legal hold tags are cleared out. There can be a maximum of 1000 blob containers with hasLegalHold=true for a given account.
  final bool? hasLegalHold,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The ImmutabilityPolicy property of the container.
  final ImmutabilityPolicyPropertiesResponse? immutabilityPolicy,

  /// The object level immutability property of the container. The property is immutable and can only be set to true at the container creation time. Existing containers must undergo a migration process.
  final ImmutableStorageWithVersioningResponse? immutableStorageWithVersioning,

  /// Returns the date and time the container was last modified.
  final String? lastModifiedTime,

  /// Specifies whether the lease on a container is of infinite or fixed duration, only when the container is leased.
  final String? leaseDuration,

  /// Lease state of the container.
  final String? leaseState,

  /// The lease status of the container.
  final String? leaseStatus,

  /// The LegalHold property of the container.
  final LegalHoldPropertiesResponse? legalHold,

  /// A name-value pair to associate with the container as metadata.
  final Map<String, String>? metadata,

  /// The name of the resource
  final String? name,

  /// Specifies whether data in the container may be accessed publicly and the level of access.
  final String? publicAccess,

  /// Remaining retention days for soft deleted blob container.
  final int? remainingRetentionDays,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// The version of the deleted blob container.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'defaultEncryptionScope': ?defaultEncryptionScope,
      'deleted': ?deleted,
      'deletedTime': ?deletedTime,
      'denyEncryptionScopeOverride': ?denyEncryptionScopeOverride,
      'enableNfsV3AllSquash': ?enableNfsV3AllSquash,
      'enableNfsV3RootSquash': ?enableNfsV3RootSquash,
      'etag': ?etag,
      'hasImmutabilityPolicy': ?hasImmutabilityPolicy,
      'hasLegalHold': ?hasLegalHold,
      'id': ?id,
      'immutabilityPolicy': ?immutabilityPolicy?.toMap(),
      'immutableStorageWithVersioning': ?immutableStorageWithVersioning
          ?.toMap(),
      'lastModifiedTime': ?lastModifiedTime,
      'leaseDuration': ?leaseDuration,
      'leaseState': ?leaseState,
      'leaseStatus': ?leaseStatus,
      'legalHold': ?legalHold?.toMap(),
      'metadata': ?metadata,
      'name': ?name,
      'publicAccess': ?publicAccess,
      'remainingRetentionDays': ?remainingRetentionDays,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      defaultEncryptionScope: pulumi.decodeOptional(
        map['defaultEncryptionScope'],
        pulumi.decodeString,
      ),
      deleted: pulumi.decodeOptional(map['deleted'], pulumi.decodeBool),
      deletedTime: pulumi.decodeOptional(
        map['deletedTime'],
        pulumi.decodeString,
      ),
      denyEncryptionScopeOverride: pulumi.decodeOptional(
        map['denyEncryptionScopeOverride'],
        pulumi.decodeBool,
      ),
      enableNfsV3AllSquash: pulumi.decodeOptional(
        map['enableNfsV3AllSquash'],
        pulumi.decodeBool,
      ),
      enableNfsV3RootSquash: pulumi.decodeOptional(
        map['enableNfsV3RootSquash'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      hasImmutabilityPolicy: pulumi.decodeOptional(
        map['hasImmutabilityPolicy'],
        pulumi.decodeBool,
      ),
      hasLegalHold: pulumi.decodeOptional(
        map['hasLegalHold'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      immutabilityPolicy: pulumi.decodeNullableObject(
        map['immutabilityPolicy'],
        ImmutabilityPolicyPropertiesResponse.fromMap,
      ),
      immutableStorageWithVersioning: pulumi.decodeNullableObject(
        map['immutableStorageWithVersioning'],
        ImmutableStorageWithVersioningResponse.fromMap,
      ),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      leaseDuration: pulumi.decodeOptional(
        map['leaseDuration'],
        pulumi.decodeString,
      ),
      leaseState: pulumi.decodeOptional(map['leaseState'], pulumi.decodeString),
      leaseStatus: pulumi.decodeOptional(
        map['leaseStatus'],
        pulumi.decodeString,
      ),
      legalHold: pulumi.decodeNullableObject(
        map['legalHold'],
        LegalHoldPropertiesResponse.fromMap,
      ),
      metadata: pulumi.decodeOptional(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicAccess: pulumi.decodeOptional(
        map['publicAccess'],
        pulumi.decodeString,
      ),
      remainingRetentionDays: pulumi.decodeOptional(
        map['remainingRetentionDays'],
        pulumi.decodeInt,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
