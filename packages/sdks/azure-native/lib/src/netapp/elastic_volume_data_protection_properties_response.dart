// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elastic_volume_backup_properties_response.dart';
import 'elastic_volume_snapshot_properties_response.dart';

/// Data protection configuration option for the volume, including snapshot policies and backup.
class const ElasticVolumeDataProtectionPropertiesResponse({
  /// Used to configure backups on an elastic volume.
  final pulumi.Input<ElasticVolumeBackupPropertiesResponse?>? backup,

  /// Used to apply a snapshot policy to a volume.
  final pulumi.Input<ElasticVolumeSnapshotPropertiesResponse?>? snapshot,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backup':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticVolumeBackupPropertiesResponse,
            Map<String, dynamic>
          >(backup, (value) => value.toMap()),
      'snapshot':
          ?pulumi.Input.mapOptionalInputValue<
            ElasticVolumeSnapshotPropertiesResponse,
            Map<String, dynamic>
          >(snapshot, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backup: pulumi.decodeOptionalObjectInput(
        map['backup'],
        ElasticVolumeBackupPropertiesResponse.fromMap,
      ),
      snapshot: pulumi.decodeOptionalObjectInput(
        map['snapshot'],
        ElasticVolumeSnapshotPropertiesResponse.fromMap,
      ),
    );
  }
}
