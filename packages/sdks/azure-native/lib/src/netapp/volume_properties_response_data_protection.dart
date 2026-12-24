// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replication_object_response.dart';
import 'volume_backup_properties_response.dart';
import 'volume_relocation_properties_response.dart';
import 'volume_snapshot_properties_response.dart';

/// DataProtection type volumes include an object containing details of the replication
class const VolumePropertiesResponseDataProtection({
  /// Backup Properties
  final pulumi.Input<VolumeBackupPropertiesResponse?>? backup,

  /// Replication properties
  final pulumi.Input<ReplicationObjectResponse?>? replication,

  /// Snapshot properties.
  final pulumi.Input<VolumeSnapshotPropertiesResponse?>? snapshot,

  /// VolumeRelocation properties
  final pulumi.Input<VolumeRelocationPropertiesResponse?>? volumeRelocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeBackupPropertiesResponse,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'replication':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicationObjectResponse,
            Map<String, dynamic>
          >(replication, (value) => value.toMap()),
      'snapshot':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeSnapshotPropertiesResponse,
            Map<String, dynamic>
          >(snapshot, (value) => value.toMap()),
      'volumeRelocation':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeRelocationPropertiesResponse,
            Map<String, dynamic>
          >(volumeRelocation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeOptionalObjectInput(
        map['backup'],
        VolumeBackupPropertiesResponse.fromMap,
      ),
      replication: pulumi.decodeOptionalObjectInput(
        map['replication'],
        ReplicationObjectResponse.fromMap,
      ),
      snapshot: pulumi.decodeOptionalObjectInput(
        map['snapshot'],
        VolumeSnapshotPropertiesResponse.fromMap,
      ),
      volumeRelocation: pulumi.decodeOptionalObjectInput(
        map['volumeRelocation'],
        VolumeRelocationPropertiesResponse.fromMap,
      ),
    );
  }
}
