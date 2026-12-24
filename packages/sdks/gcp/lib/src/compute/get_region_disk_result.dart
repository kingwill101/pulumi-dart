// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_disk_async_primary_disk.dart';
import 'get_region_disk_disk_encryption_key.dart';
import 'get_region_disk_guest_os_feature.dart';
import 'get_region_disk_source_image_encryption_key.dart';
import 'get_region_disk_source_snapshot_encryption_key.dart';

/// Result data returned by getRegionDisk.
class const GetRegionDiskResult({
  final String? accessMode,
  final List<GetRegionDiskAsyncPrimaryDisk>? asyncPrimaryDisks,
  final bool? createSnapshotBeforeDestroy,
  final String? createSnapshotBeforeDestroyPrefix,
  final String? creationTimestamp,
  final String? deletionPolicy,
  final String? description,
  final List<GetRegionDiskDiskEncryptionKey>? diskEncryptionKeys,
  final String? diskId,
  final Map<String, String>? effectiveLabels,
  final bool? eraseWindowsVssSignature,
  final List<GetRegionDiskGuestOsFeature>? guestOsFeatures,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? image,
  final String? interface,
  final String? labelFingerprint,
  final Map<String, String>? labels,
  final String? lastAttachTimestamp,
  final String? lastDetachTimestamp,
  final List<String>? licenses,
  final String? name,
  final int? physicalBlockSizeBytes,
  final String? project,
  final int? provisionedIops,
  final int? provisionedThroughput,
  final Map<String, String>? pulumiLabels,
  final String? region,
  final List<String>? replicaZones,
  final String? selfLink,
  final int? size,
  final String? snapshot,
  final String? sourceDisk,
  final String? sourceDiskId,
  final List<GetRegionDiskSourceImageEncryptionKey>? sourceImageEncryptionKeys,
  final String? sourceImageId,
  final List<GetRegionDiskSourceSnapshotEncryptionKey>?
  sourceSnapshotEncryptionKeys,
  final String? sourceSnapshotId,
  final String? type,
  final List<String>? users,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessMode': ?accessMode,
      'asyncPrimaryDisks': ?switch (asyncPrimaryDisks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionDiskAsyncPrimaryDisk,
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
            GetRegionDiskDiskEncryptionKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'diskId': ?diskId,
      'effectiveLabels': ?effectiveLabels,
      'eraseWindowsVssSignature': ?eraseWindowsVssSignature,
      'guestOsFeatures': ?switch (guestOsFeatures) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionDiskGuestOsFeature,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'image': ?image,
      'interface': ?interface,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'lastAttachTimestamp': ?lastAttachTimestamp,
      'lastDetachTimestamp': ?lastDetachTimestamp,
      'licenses': ?licenses,
      'name': ?name,
      'physicalBlockSizeBytes': ?physicalBlockSizeBytes,
      'project': ?project,
      'provisionedIops': ?provisionedIops,
      'provisionedThroughput': ?provisionedThroughput,
      'pulumiLabels': ?pulumiLabels,
      'region': ?region,
      'replicaZones': ?replicaZones,
      'selfLink': ?selfLink,
      'size': ?size,
      'snapshot': ?snapshot,
      'sourceDisk': ?sourceDisk,
      'sourceDiskId': ?sourceDiskId,
      'sourceImageEncryptionKeys': ?switch (sourceImageEncryptionKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionDiskSourceImageEncryptionKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceImageId': ?sourceImageId,
      'sourceSnapshotEncryptionKeys': ?switch (sourceSnapshotEncryptionKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionDiskSourceSnapshotEncryptionKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceSnapshotId': ?sourceSnapshotId,
      'type': ?type,
      'users': ?users,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessMode: pulumi.decodeOptional(map['accessMode'], pulumi.decodeString),
      asyncPrimaryDisks: pulumi.decodeOptional(
        map['asyncPrimaryDisks'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionDiskAsyncPrimaryDisk.fromMap,
        ),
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
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionDiskDiskEncryptionKey.fromMap,
        ),
      ),
      diskId: pulumi.decodeOptional(map['diskId'], pulumi.decodeString),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      eraseWindowsVssSignature: pulumi.decodeOptional(
        map['eraseWindowsVssSignature'],
        pulumi.decodeBool,
      ),
      guestOsFeatures: pulumi.decodeOptional(
        map['guestOsFeatures'],
        (value) =>
            pulumi.decodeObjectList(value, GetRegionDiskGuestOsFeature.fromMap),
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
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
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      replicaZones: pulumi.decodeOptional(
        map['replicaZones'],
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
          GetRegionDiskSourceImageEncryptionKey.fromMap,
        ),
      ),
      sourceImageId: pulumi.decodeOptional(
        map['sourceImageId'],
        pulumi.decodeString,
      ),
      sourceSnapshotEncryptionKeys: pulumi.decodeOptional(
        map['sourceSnapshotEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRegionDiskSourceSnapshotEncryptionKey.fromMap,
        ),
      ),
      sourceSnapshotId: pulumi.decodeOptional(
        map['sourceSnapshotId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      users: pulumi.decodeOptional(
        map['users'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
