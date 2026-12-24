// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_boot_disk_initialize_param_source_image_encryption_key.dart';
import 'get_instance_boot_disk_initialize_param_source_snapshot_encryption_key.dart';

class const GetInstanceBootDiskInitializeParam({
  /// The architecture of the disk. One of "X86_64" or "ARM64".
  required final pulumi.Input<String> architecture,

  /// A flag to enable confidential compute mode on boot disk
  required final pulumi.Input<bool> enableConfidentialCompute,

  /// The image from which this disk was initialised.
  required final pulumi.Input<String> image,

  /// A set of key/value label pairs assigned to the disk.
  required final pulumi.Input<Map<String, String>> labels,

  /// Indicates how many IOPS to provision for the disk. This sets the number of I/O operations per second that the disk can handle.
  required final pulumi.Input<int> provisionedIops,

  /// Indicates how much throughput to provision for the disk. This sets the number of throughput mb per second that the disk can handle.
  required final pulumi.Input<int> provisionedThroughput,

  /// A list of short names or selfLinks of zones in which to create a regional disk.
  required final pulumi.Input<List<String>> replicaZones,

  /// A map of resource manager tags. Resource manager tag keys and values have the same definition as resource manager tags. Keys must be in the format tagKeys/{tag_key_id}, and values are in the format tagValues/456. The field is ignored (both PUT & PATCH) when empty.
  required final pulumi.Input<Map<String, String>> resourceManagerTags,

  /// A list of selfLinks to resource policies attached to the selected `bootDisk`
  required final pulumi.Input<List<String>> resourcePolicies,

  /// The size of the image in gigabytes.
  required final pulumi.Input<int> size,

  /// The snapshot from which this disk was initialised.
  required final pulumi.Input<String> snapshot,

  /// The encryption key used to decrypt the source image.
  required final pulumi.Input<
    List<GetInstanceBootDiskInitializeParamSourceImageEncryptionKey>
  >
  sourceImageEncryptionKeys,

  /// The encryption key used to decrypt the source snapshot.
  required final pulumi.Input<
    List<GetInstanceBootDiskInitializeParamSourceSnapshotEncryptionKey>
  >
  sourceSnapshotEncryptionKeys,

  /// The URL of the storage pool in which the new disk is created
  required final pulumi.Input<String> storagePool,

  /// The accelerator type resource exposed to this instance. E.g. `nvidia-tesla-k80`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'architecture': architecture,
      'enableConfidentialCompute': enableConfidentialCompute,
      'image': image,
      'labels': labels,
      'provisionedIops': provisionedIops,
      'provisionedThroughput': provisionedThroughput,
      'replicaZones': replicaZones,
      'resourceManagerTags': resourceManagerTags,
      'resourcePolicies': resourcePolicies,
      'size': size,
      'snapshot': snapshot,
      'sourceImageEncryptionKeys':
          pulumi.Input.mapInputValue<
            List<GetInstanceBootDiskInitializeParamSourceImageEncryptionKey>,
            List<Map<String, dynamic>>
          >(
            sourceImageEncryptionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceBootDiskInitializeParamSourceImageEncryptionKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sourceSnapshotEncryptionKeys':
          pulumi.Input.mapInputValue<
            List<GetInstanceBootDiskInitializeParamSourceSnapshotEncryptionKey>,
            List<Map<String, dynamic>>
          >(
            sourceSnapshotEncryptionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceBootDiskInitializeParamSourceSnapshotEncryptionKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storagePool': storagePool,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      architecture: pulumi.decodeInput(
        map['architecture'],
        pulumi.decodeString,
      ),
      enableConfidentialCompute: pulumi.decodeInput(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      provisionedIops: pulumi.decodeInput(
        map['provisionedIops'],
        pulumi.decodeInt,
      ),
      provisionedThroughput: pulumi.decodeInput(
        map['provisionedThroughput'],
        pulumi.decodeInt,
      ),
      replicaZones: pulumi.decodeInput(
        map['replicaZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceManagerTags: pulumi.decodeInput(
        map['resourceManagerTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourcePolicies: pulumi.decodeInput(
        map['resourcePolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      size: pulumi.decodeInput(map['size'], pulumi.decodeInt),
      snapshot: pulumi.decodeInput(map['snapshot'], pulumi.decodeString),
      sourceImageEncryptionKeys: pulumi.decodeInput(
        map['sourceImageEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceBootDiskInitializeParamSourceImageEncryptionKey.fromMap,
        ),
      ),
      sourceSnapshotEncryptionKeys: pulumi.decodeInput(
        map['sourceSnapshotEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceBootDiskInitializeParamSourceSnapshotEncryptionKey.fromMap,
        ),
      ),
      storagePool: pulumi.decodeInput(map['storagePool'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
