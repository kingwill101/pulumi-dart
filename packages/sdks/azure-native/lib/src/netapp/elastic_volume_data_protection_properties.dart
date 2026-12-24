// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_volume_backup_properties.dart';
import 'elastic_volume_snapshot_properties.dart';

/// Data protection configuration option for the volume, including snapshot policies and backup.
class const ElasticVolumeDataProtectionProperties({
  /// Used to configure backups on an elastic volume.
  final pulumi.Input<ElasticVolumeBackupProperties?>? backup,

  /// Used to apply a snapshot policy to a volume.
  final pulumi.Input<ElasticVolumeSnapshotProperties?>? snapshot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticVolumeBackupProperties,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'snapshot':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticVolumeSnapshotProperties,
            Map<String, dynamic>
          >(snapshot, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeOptionalObjectInput(
        map['backup'],
        ElasticVolumeBackupProperties.fromMap,
      ),
      snapshot: pulumi.decodeOptionalObjectInput(
        map['snapshot'],
        ElasticVolumeSnapshotProperties.fromMap,
      ),
    );
  }
}
