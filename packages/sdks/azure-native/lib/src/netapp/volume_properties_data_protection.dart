// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_object.dart';
import 'volume_backup_properties.dart';
import 'volume_relocation_properties.dart';
import 'volume_snapshot_properties.dart';

/// DataProtection type volumes include an object containing details of the replication
class const VolumePropertiesDataProtection({
  /// Backup Properties
  final pulumi.Input<VolumeBackupProperties?>? backup,

  /// Replication properties
  final pulumi.Input<ReplicationObject?>? replication,

  /// Snapshot properties.
  final pulumi.Input<VolumeSnapshotProperties?>? snapshot,

  /// VolumeRelocation properties
  final pulumi.Input<VolumeRelocationProperties?>? volumeRelocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeBackupProperties,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'replication':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicationObject,
            Map<String, dynamic>
          >(replication, (value) => value.toMap()),
      'snapshot':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeSnapshotProperties,
            Map<String, dynamic>
          >(snapshot, (value) => value.toMap()),
      'volumeRelocation':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeRelocationProperties,
            Map<String, dynamic>
          >(volumeRelocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeOptionalObjectInput(
        map['backup'],
        VolumeBackupProperties.fromMap,
      ),
      replication: pulumi.decodeOptionalObjectInput(
        map['replication'],
        ReplicationObject.fromMap,
      ),
      snapshot: pulumi.decodeOptionalObjectInput(
        map['snapshot'],
        VolumeSnapshotProperties.fromMap,
      ),
      volumeRelocation: pulumi.decodeOptionalObjectInput(
        map['volumeRelocation'],
        VolumeRelocationProperties.fromMap,
      ),
    );
  }
}
