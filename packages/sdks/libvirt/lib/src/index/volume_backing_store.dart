// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_backing_store_format.dart';
import 'volume_backing_store_permissions.dart';

class const VolumeBackingStore({
  /// Sets the format type for the backing store of the storage volume.
  final pulumi.Input<VolumeBackingStoreFormat?>? format,

  /// Defines the path to the backing store for the storage volume.
  required final pulumi.Input<String> path,

  /// Configures the permissions for the backing store of the storage volume.
  final pulumi.Input<VolumeBackingStorePermissions?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeBackingStoreFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'path': path,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeBackingStorePermissions,
            Map<String, dynamic>
          >(permissions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        VolumeBackingStoreFormat.fromMap,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalObjectInput(
        map['permissions'],
        VolumeBackingStorePermissions.fromMap,
      ),
    );
  }
}
