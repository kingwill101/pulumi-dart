// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pool_target_encryption.dart';
import 'pool_target_permissions.dart';
import 'pool_target_timestamps.dart';

class const PoolTarget({
  /// Configures the encryption settings for the storage volume.
  final pulumi.Input<PoolTargetEncryption?>? encryption,

  /// Defines the path in the host filesystem where the storage pool is mapped.
  final pulumi.Input<String?>? path,

  /// Configures the permissions for the storage pool target.
  final pulumi.Input<PoolTargetPermissions?>? permissions,

  /// Sets the timestamp attributes for the storage pool target.
  final pulumi.Input<PoolTargetTimestamps?>? timestamps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            PoolTargetEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'path': ?path,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            PoolTargetPermissions,
            Map<String, dynamic>
          >(permissions, (value) => value.toMap()),
      'timestamps':
          ?pulumi.Input.mapOptionalInputValue<
            PoolTargetTimestamps,
            Map<String, dynamic>
          >(timestamps, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        PoolTargetEncryption.fromMap,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalObjectInput(
        map['permissions'],
        PoolTargetPermissions.fromMap,
      ),
      timestamps: pulumi.decodeOptionalObjectInput(
        map['timestamps'],
        PoolTargetTimestamps.fromMap,
      ),
    );
  }
}
