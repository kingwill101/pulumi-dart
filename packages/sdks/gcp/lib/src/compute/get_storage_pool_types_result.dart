// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_storage_pool_types_deprecated.dart';

/// Result data returned by getStoragePoolTypes.
class const GetStoragePoolTypesResult({
  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,

  /// (Output)
  /// An optional RFC3339 timestamp on or after which the state of this resource is intended to change to DEPRECATED.
  /// This is only informational and the status will not change unless the client explicitly changes it.
  final List<GetStoragePoolTypesDeprecated>? deprecateds,

  /// An optional description of this resource.
  final String? description,

  /// The unique identifier for the resource. This identifier is defined by the server.
  final int? id,

  /// Type of the resource. Always compute#storagePoolType for storage pool types.
  final String? kind,

  /// Maximum storage pool size in GB.
  final int? maxPoolProvisionedCapacityGb,

  /// Maximum provisioned IOPS.
  final int? maxPoolProvisionedIops,

  /// Maximum provisioned throughput.
  final int? maxPoolProvisionedThroughput,

  /// Minimum storage pool size in GB.
  final int? minPoolProvisionedCapacityGb,

  /// Minimum provisioned IOPS.
  final int? minPoolProvisionedIops,

  /// Minimum provisioned throughput.
  final int? minPoolProvisionedThroughput,

  /// Name of the resource.
  final String? name,
  final String? project,

  /// Server-defined URL for the resource.
  final String? selfLink,

  /// Server-defined URL for this resource with the resource id.
  final String? selfLinkWithId,
  final String? storagePoolType,

  /// The list of disk types supported in this storage pool type.
  final List<String>? supportedDiskTypes,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creationTimestamp': ?creationTimestamp,
      'deprecateds': ?switch (deprecateds) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetStoragePoolTypesDeprecated,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'description': ?description,
      'id': ?id,
      'kind': ?kind,
      'maxPoolProvisionedCapacityGb': ?maxPoolProvisionedCapacityGb,
      'maxPoolProvisionedIops': ?maxPoolProvisionedIops,
      'maxPoolProvisionedThroughput': ?maxPoolProvisionedThroughput,
      'minPoolProvisionedCapacityGb': ?minPoolProvisionedCapacityGb,
      'minPoolProvisionedIops': ?minPoolProvisionedIops,
      'minPoolProvisionedThroughput': ?minPoolProvisionedThroughput,
      'name': ?name,
      'project': ?project,
      'selfLink': ?selfLink,
      'selfLinkWithId': ?selfLinkWithId,
      'storagePoolType': ?storagePoolType,
      'supportedDiskTypes': ?supportedDiskTypes,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deprecateds: pulumi.decodeOptional(
        map['deprecateds'],
        (value) => pulumi.decodeObjectList(
          value,
          GetStoragePoolTypesDeprecated.fromMap,
        ),
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeInt),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      maxPoolProvisionedCapacityGb: pulumi.decodeOptional(
        map['maxPoolProvisionedCapacityGb'],
        pulumi.decodeInt,
      ),
      maxPoolProvisionedIops: pulumi.decodeOptional(
        map['maxPoolProvisionedIops'],
        pulumi.decodeInt,
      ),
      maxPoolProvisionedThroughput: pulumi.decodeOptional(
        map['maxPoolProvisionedThroughput'],
        pulumi.decodeInt,
      ),
      minPoolProvisionedCapacityGb: pulumi.decodeOptional(
        map['minPoolProvisionedCapacityGb'],
        pulumi.decodeInt,
      ),
      minPoolProvisionedIops: pulumi.decodeOptional(
        map['minPoolProvisionedIops'],
        pulumi.decodeInt,
      ),
      minPoolProvisionedThroughput: pulumi.decodeOptional(
        map['minPoolProvisionedThroughput'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      selfLinkWithId: pulumi.decodeOptional(
        map['selfLinkWithId'],
        pulumi.decodeString,
      ),
      storagePoolType: pulumi.decodeOptional(
        map['storagePoolType'],
        pulumi.decodeString,
      ),
      supportedDiskTypes: pulumi.decodeOptional(
        map['supportedDiskTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
