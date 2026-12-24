// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_target_encryption.dart';
import 'volume_target_format.dart';
import 'volume_target_permissions.dart';
import 'volume_target_timestamps.dart';

class const VolumeTarget({
  /// Configures the cluster size of the storage volume.
  final pulumi.Input<double?>? clusterSize,

  /// Specifies the units for the cluster size of the storage volume.
  final pulumi.Input<String?>? clusterSizeUnit,

  /// Sets compatibility settings for the storage volume target.
  final pulumi.Input<String?>? compat,

  /// Configures the encryption settings for the storage volume.
  final pulumi.Input<VolumeTargetEncryption?>? encryption,

  /// Enables specific features for the storage volume target.
  final pulumi.Input<List<Map<String, dynamic>>?>? features,

  /// Sets the format type for the backing store of the storage volume.
  final pulumi.Input<VolumeTargetFormat?>? format,

  /// Volume path on the host filesystem
  final pulumi.Input<String?>? path,

  /// Configures the permissions for the backing store of the storage volume.
  final pulumi.Input<VolumeTargetPermissions?>? permissions,

  /// Records the timestamp information for the storage volume target.
  final pulumi.Input<VolumeTargetTimestamps?>? timestamps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterSize': ?clusterSize,
      'clusterSizeUnit': ?clusterSizeUnit,
      'compat': ?compat,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeTargetEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'features': ?features,
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeTargetFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'path': ?path,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeTargetPermissions,
            Map<String, dynamic>
          >(permissions, (value) => value.toMap()),
      'timestamps':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeTargetTimestamps,
            Map<String, dynamic>
          >(timestamps, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterSize: pulumi.decodeOptionalInput(
        map['clusterSize'],
        pulumi.decodeNumber,
      ),
      clusterSizeUnit: pulumi.decodeOptionalInput(
        map['clusterSizeUnit'],
        pulumi.decodeString,
      ),
      compat: pulumi.decodeOptionalInput(map['compat'], pulumi.decodeString),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        VolumeTargetEncryption.fromMap,
      ),
      features: pulumi.decodeOptionalInput(
        map['features'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        VolumeTargetFormat.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalObjectInput(
        map['permissions'],
        VolumeTargetPermissions.fromMap,
      ),
      timestamps: pulumi.decodeOptionalObjectInput(
        map['timestamps'],
        VolumeTargetTimestamps.fromMap,
      ),
    );
  }
}
