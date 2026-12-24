// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_from_machine_image_boot_disk_initialize_params_source_image_encryption_key.dart';
import 'instance_from_machine_image_boot_disk_initialize_params_source_snapshot_encryption_key.dart';

class const InstanceFromMachineImageBootDiskInitializeParams({
  /// The architecture of the disk. One of "X86_64" or "ARM64".
  final pulumi.Input<String?>? architecture,

  /// A flag to enable confidential compute mode on boot disk
  final pulumi.Input<bool?>? enableConfidentialCompute,

  /// The image from which this disk was initialised.
  final pulumi.Input<String?>? image,

  /// A set of key/value label pairs assigned to the disk.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Indicates how many IOPS to provision for the disk. This sets the number of I/O operations per second that the disk can handle.
  final pulumi.Input<int?>? provisionedIops,

  /// Indicates how much throughput to provision for the disk. This sets the number of throughput mb per second that the disk can handle.
  final pulumi.Input<int?>? provisionedThroughput,

  /// A list of short names or selfLinks of zones in which to create a regional disk.
  final pulumi.Input<List<String>?>? replicaZones,

  /// A map of resource manager tags. Resource manager tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456. The field is ignored (both PUT & PATCH) when empty.
  final pulumi.Input<Map<String, String>?>? resourceManagerTags,

  /// A list of selfLinks of resource policies to attach to the instance's boot disk. Modifying this list will cause the instance to recreate. Currently a max of 1 resource policy is supported.
  final pulumi.Input<String?>? resourcePolicies,

  /// The size of the image in gigabytes.
  final pulumi.Input<int?>? size,

  /// The snapshot from which this disk was initialised.
  final pulumi.Input<String?>? snapshot,

  /// The encryption key used to decrypt the source image.
  final pulumi.Input<
    InstanceFromMachineImageBootDiskInitializeParamsSourceImageEncryptionKey?
  >?
  sourceImageEncryptionKey,

  /// The encryption key used to decrypt the source snapshot.
  final pulumi.Input<
    InstanceFromMachineImageBootDiskInitializeParamsSourceSnapshotEncryptionKey?
  >?
  sourceSnapshotEncryptionKey,

  /// The URL of the storage pool in which the new disk is created
  final pulumi.Input<String?>? storagePool,

  /// The Google Compute Engine disk type. Such as pd-standard, pd-ssd or pd-balanced.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': ?architecture,
      'enableConfidentialCompute': ?enableConfidentialCompute,
      'image': ?image,
      'labels': ?labels,
      'provisionedIops': ?provisionedIops,
      'provisionedThroughput': ?provisionedThroughput,
      'replicaZones': ?replicaZones,
      'resourceManagerTags': ?resourceManagerTags,
      'resourcePolicies': ?resourcePolicies,
      'size': ?size,
      'snapshot': ?snapshot,
      'sourceImageEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageBootDiskInitializeParamsSourceImageEncryptionKey,
            Map<String, dynamic>
          >(sourceImageEncryptionKey, (value) => value.toMap()),
      'sourceSnapshotEncryptionKey':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceFromMachineImageBootDiskInitializeParamsSourceSnapshotEncryptionKey,
            Map<String, dynamic>
          >(sourceSnapshotEncryptionKey, (value) => value.toMap()),
      'storagePool': ?storagePool,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeOptionalInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      enableConfidentialCompute: pulumi.decodeOptionalInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisionedIops: pulumi.decodeOptionalInput(
        map['provisionedIops'],
        pulumi.decodeInt,
      ),
      provisionedThroughput: pulumi.decodeOptionalInput(
        map['provisionedThroughput'],
        pulumi.decodeInt,
      ),
      replicaZones: pulumi.decodeOptionalInput(
        map['replicaZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceManagerTags: pulumi.decodeOptionalInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourcePolicies: pulumi.decodeOptionalInput(
        map['resourcePolicies'],
        pulumi.decodeString,
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      snapshot: pulumi.decodeOptionalInput(
        map['snapshot'],
        pulumi.decodeString,
      ),
      sourceImageEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['sourceImageEncryptionKey'],
        InstanceFromMachineImageBootDiskInitializeParamsSourceImageEncryptionKey
            .fromMap,
      ),
      sourceSnapshotEncryptionKey: pulumi.decodeOptionalObjectInput(
        map['sourceSnapshotEncryptionKey'],
        InstanceFromMachineImageBootDiskInitializeParamsSourceSnapshotEncryptionKey
            .fromMap,
      ),
      storagePool: pulumi.decodeOptionalInput(
        map['storagePool'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
