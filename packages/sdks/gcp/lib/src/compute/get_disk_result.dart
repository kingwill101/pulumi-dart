// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_disk_async_primary_disk.dart';
import 'get_disk_disk_encryption_key.dart';
import 'get_disk_guest_os_feature.dart';
import 'get_disk_param.dart';
import 'get_disk_source_image_encryption_key.dart';
import 'get_disk_source_snapshot_encryption_key.dart';

/// Result data returned by getDisk.
class const GetDiskResult({
  final String? accessMode,
  final String? architecture,
  final List<GetDiskAsyncPrimaryDisk>? asyncPrimaryDisks,
  final bool? createSnapshotBeforeDestroy,
  final String? createSnapshotBeforeDestroyPrefix,

  /// Creation timestamp in RFC3339 text format.
  final String? creationTimestamp,
  final String? deletionPolicy,

  /// The optional description of this resource.
  final String? description,
  final List<GetDiskDiskEncryptionKey>? diskEncryptionKeys,
  final String? diskId,
  final Map<String, String>? effectiveLabels,
  final bool? enableConfidentialCompute,
  final bool? eraseWindowsVssSignature,
  final List<GetDiskGuestOsFeature>? guestOsFeatures,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The image from which to initialize this disk.
  final String? image,
  final String? interface,

  /// The fingerprint used for optimistic locking of this resource.  Used
  /// internally during updates.
  final String? labelFingerprint,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final Map<String, String>? labels,

  /// Last attach timestamp in RFC3339 text format.
  final String? lastAttachTimestamp,

  /// Last detach timestamp in RFC3339 text format.
  final String? lastDetachTimestamp,
  final List<String>? licenses,
  final bool? multiWriter,
  final String? name,
  final List<GetDiskParam>? params,

  /// Physical block size of the persistent disk, in bytes.
  final int? physicalBlockSizeBytes,
  final String? project,
  final int? provisionedIops,
  final int? provisionedThroughput,
  final Map<String, String>? pulumiLabels,
  final List<String>? resourcePolicies,

  /// The URI of the created resource.
  final String? selfLink,

  /// Size of the persistent disk, specified in GB.
  final int? size,

  /// The source snapshot used to create this disk.
  final String? snapshot,
  final String? sourceDisk,
  final String? sourceDiskId,

  /// The customer-supplied encryption key of the source image.
  final List<GetDiskSourceImageEncryptionKey>? sourceImageEncryptionKeys,

  /// The ID value of the image used to create this disk. This value
  /// identifies the exact image that was used to create this persistent
  /// disk. For example, if you created the persistent disk from an image
  /// that was later deleted and recreated under the same name, the source
  /// image ID would identify the exact version of the image that was used.
  final String? sourceImageId,
  final String? sourceInstantSnapshot,
  final String? sourceInstantSnapshotId,

  /// The customer-supplied encryption key of the source snapshot.
  final List<GetDiskSourceSnapshotEncryptionKey>? sourceSnapshotEncryptionKeys,

  /// The unique ID of the snapshot used to create this disk. This value
  /// identifies the exact snapshot that was used to create this persistent
  /// disk. For example, if you created the persistent disk from a snapshot
  /// that was later deleted and recreated under the same name, the source
  /// snapshot ID would identify the exact version of the snapshot that was
  /// used.
  final String? sourceSnapshotId,
  final String? sourceStorageObject,
  final String? storagePool,

  /// URL of the disk type resource describing which disk type to use to
  /// create the disk.
  final String? type,

  /// Links to the users of the disk (attached instances) in form:
  /// project/zones/zone/instances/instance
  final List<String>? users,

  /// A reference to the zone where the disk resides.
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'architecture': ?architecture,
      'asyncPrimaryDisks': ?switch (asyncPrimaryDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDiskAsyncPrimaryDisk,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createSnapshotBeforeDestroy': ?createSnapshotBeforeDestroy,
      'createSnapshotBeforeDestroyPrefix': ?createSnapshotBeforeDestroyPrefix,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'diskEncryptionKeys': ?switch (diskEncryptionKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDiskDiskEncryptionKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'diskId': ?diskId,
      'effectiveLabels': ?effectiveLabels,
      'enableConfidentialCompute': ?enableConfidentialCompute,
      'eraseWindowsVssSignature': ?eraseWindowsVssSignature,
      'guestOsFeatures': ?switch (guestOsFeatures) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDiskGuestOsFeature, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'image': ?image,
      'interface': ?interface,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'lastAttachTimestamp': ?lastAttachTimestamp,
      'lastDetachTimestamp': ?lastDetachTimestamp,
      'licenses': ?licenses,
      'multiWriter': ?multiWriter,
      'name': ?name,
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDiskParam, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'physicalBlockSizeBytes': ?physicalBlockSizeBytes,
      'project': ?project,
      'provisionedIops': ?provisionedIops,
      'provisionedThroughput': ?provisionedThroughput,
      'pulumiLabels': ?pulumiLabels,
      'resourcePolicies': ?resourcePolicies,
      'selfLink': ?selfLink,
      'size': ?size,
      'snapshot': ?snapshot,
      'sourceDisk': ?sourceDisk,
      'sourceDiskId': ?sourceDiskId,
      'sourceImageEncryptionKeys': ?switch (sourceImageEncryptionKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDiskSourceImageEncryptionKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceImageId': ?sourceImageId,
      'sourceInstantSnapshot': ?sourceInstantSnapshot,
      'sourceInstantSnapshotId': ?sourceInstantSnapshotId,
      'sourceSnapshotEncryptionKeys': ?switch (sourceSnapshotEncryptionKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDiskSourceSnapshotEncryptionKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceSnapshotId': ?sourceSnapshotId,
      'sourceStorageObject': ?sourceStorageObject,
      'storagePool': ?storagePool,
      'type': ?type,
      'users': ?users,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptional(map['accessMode'], pulumi.decodeString),
      architecture: pulumi.decodeOptional(
        map['architecture'],
        pulumi.decodeString,
      ),
      asyncPrimaryDisks: pulumi.decodeOptional(
        map['asyncPrimaryDisks'],
        (value) =>
            pulumi.decodeObjectList(value, GetDiskAsyncPrimaryDisk.fromMap),
      ),
      createSnapshotBeforeDestroy: pulumi.decodeOptional(
        map['createSnapshotBeforeDestroy'],
        pulumi.decodeBool,
      ),
      createSnapshotBeforeDestroyPrefix: pulumi.decodeOptional(
        map['createSnapshotBeforeDestroyPrefix'],
        pulumi.decodeString,
      ),
      creationTimestamp: pulumi.decodeOptional(
        map['creationTimestamp'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      diskEncryptionKeys: pulumi.decodeOptional(
        map['diskEncryptionKeys'],
        (value) =>
            pulumi.decodeObjectList(value, GetDiskDiskEncryptionKey.fromMap),
      ),
      diskId: pulumi.decodeOptional(map['diskId'], pulumi.decodeString),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableConfidentialCompute: pulumi.decodeOptional(
        map['enableConfidentialCompute'],
        pulumi.decodeBool,
      ),
      eraseWindowsVssSignature: pulumi.decodeOptional(
        map['eraseWindowsVssSignature'],
        pulumi.decodeBool,
      ),
      guestOsFeatures: pulumi.decodeOptional(
        map['guestOsFeatures'],
        (value) =>
            pulumi.decodeObjectList(value, GetDiskGuestOsFeature.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      image: pulumi.decodeOptional(map['image'], pulumi.decodeString),
      interface: pulumi.decodeOptional(map['interface'], pulumi.decodeString),
      labelFingerprint: pulumi.decodeOptional(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lastAttachTimestamp: pulumi.decodeOptional(
        map['lastAttachTimestamp'],
        pulumi.decodeString,
      ),
      lastDetachTimestamp: pulumi.decodeOptional(
        map['lastDetachTimestamp'],
        pulumi.decodeString,
      ),
      licenses: pulumi.decodeOptional(
        map['licenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      multiWriter: pulumi.decodeOptional(map['multiWriter'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      params: pulumi.decodeOptional(
        map['params'],
        (value) => pulumi.decodeObjectList(value, GetDiskParam.fromMap),
      ),
      physicalBlockSizeBytes: pulumi.decodeOptional(
        map['physicalBlockSizeBytes'],
        pulumi.decodeInt,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      provisionedIops: pulumi.decodeOptional(
        map['provisionedIops'],
        pulumi.decodeInt,
      ),
      provisionedThroughput: pulumi.decodeOptional(
        map['provisionedThroughput'],
        pulumi.decodeInt,
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourcePolicies: pulumi.decodeOptional(
        map['resourcePolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeInt),
      snapshot: pulumi.decodeOptional(map['snapshot'], pulumi.decodeString),
      sourceDisk: pulumi.decodeOptional(map['sourceDisk'], pulumi.decodeString),
      sourceDiskId: pulumi.decodeOptional(
        map['sourceDiskId'],
        pulumi.decodeString,
      ),
      sourceImageEncryptionKeys: pulumi.decodeOptional(
        map['sourceImageEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDiskSourceImageEncryptionKey.fromMap,
        ),
      ),
      sourceImageId: pulumi.decodeOptional(
        map['sourceImageId'],
        pulumi.decodeString,
      ),
      sourceInstantSnapshot: pulumi.decodeOptional(
        map['sourceInstantSnapshot'],
        pulumi.decodeString,
      ),
      sourceInstantSnapshotId: pulumi.decodeOptional(
        map['sourceInstantSnapshotId'],
        pulumi.decodeString,
      ),
      sourceSnapshotEncryptionKeys: pulumi.decodeOptional(
        map['sourceSnapshotEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDiskSourceSnapshotEncryptionKey.fromMap,
        ),
      ),
      sourceSnapshotId: pulumi.decodeOptional(
        map['sourceSnapshotId'],
        pulumi.decodeString,
      ),
      sourceStorageObject: pulumi.decodeOptional(
        map['sourceStorageObject'],
        pulumi.decodeString,
      ),
      storagePool: pulumi.decodeOptional(
        map['storagePool'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      users: pulumi.decodeOptional(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
