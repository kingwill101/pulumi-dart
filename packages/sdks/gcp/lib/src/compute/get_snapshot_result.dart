// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_snapshot_param.dart';
import 'get_snapshot_snapshot_encryption_key.dart';
import 'get_snapshot_source_disk_encryption_key.dart';

/// Result data returned by getSnapshot.
class const GetSnapshotResult({
  final String? chainName,
  final String? creationTimestamp,
  final String? deletionPolicy,
  final String? description,
  final int? diskSizeGb,
  final Map<String, String>? effectiveLabels,
  final String? filter,
  final bool? guestFlush,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? labelFingerprint,
  final Map<String, String>? labels,
  final List<String>? licenses,
  final bool? mostRecent,
  final String? name,
  final List<GetSnapshotParam>? params,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? selfLink,
  final List<GetSnapshotSnapshotEncryptionKey>? snapshotEncryptionKeys,
  final int? snapshotId,
  final String? snapshotType,
  final String? sourceDisk,
  final List<GetSnapshotSourceDiskEncryptionKey>? sourceDiskEncryptionKeys,
  final String? sourceInstantSnapshot,
  final int? storageBytes,
  final List<String>? storageLocations,
  final String? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'chainName': ?chainName,
      'creationTimestamp': ?creationTimestamp,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'diskSizeGb': ?diskSizeGb,
      'effectiveLabels': ?effectiveLabels,
      'filter': ?filter,
      'guestFlush': ?guestFlush,
      'id': ?id,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'licenses': ?licenses,
      'mostRecent': ?mostRecent,
      'name': ?name,
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSnapshotParam, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'selfLink': ?selfLink,
      'snapshotEncryptionKeys': ?switch (snapshotEncryptionKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSnapshotSnapshotEncryptionKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'snapshotId': ?snapshotId,
      'snapshotType': ?snapshotType,
      'sourceDisk': ?sourceDisk,
      'sourceDiskEncryptionKeys': ?switch (sourceDiskEncryptionKeys) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSnapshotSourceDiskEncryptionKey,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceInstantSnapshot': ?sourceInstantSnapshot,
      'storageBytes': ?storageBytes,
      'storageLocations': ?storageLocations,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      chainName: pulumi.decodeOptional(map['chainName'], pulumi.decodeString),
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
      diskSizeGb: pulumi.decodeOptional(map['diskSizeGb'], pulumi.decodeInt),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      guestFlush: pulumi.decodeOptional(map['guestFlush'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labelFingerprint: pulumi.decodeOptional(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      licenses: pulumi.decodeOptional(
        map['licenses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mostRecent: pulumi.decodeOptional(map['mostRecent'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      params: pulumi.decodeOptional(
        map['params'],
        (value) => pulumi.decodeObjectList(value, GetSnapshotParam.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      snapshotEncryptionKeys: pulumi.decodeOptional(
        map['snapshotEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSnapshotSnapshotEncryptionKey.fromMap,
        ),
      ),
      snapshotId: pulumi.decodeOptional(map['snapshotId'], pulumi.decodeInt),
      snapshotType: pulumi.decodeOptional(
        map['snapshotType'],
        pulumi.decodeString,
      ),
      sourceDisk: pulumi.decodeOptional(map['sourceDisk'], pulumi.decodeString),
      sourceDiskEncryptionKeys: pulumi.decodeOptional(
        map['sourceDiskEncryptionKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSnapshotSourceDiskEncryptionKey.fromMap,
        ),
      ),
      sourceInstantSnapshot: pulumi.decodeOptional(
        map['sourceInstantSnapshot'],
        pulumi.decodeString,
      ),
      storageBytes: pulumi.decodeOptional(
        map['storageBytes'],
        pulumi.decodeInt,
      ),
      storageLocations: pulumi.decodeOptional(
        map['storageLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      zone: pulumi.decodeOptional(map['zone'], pulumi.decodeString),
    );
  }
}
