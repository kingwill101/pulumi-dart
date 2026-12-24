// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fsx_open_zfs_file_system_protocol_nfs_mount_options.dart';

class const FsxOpenZfsFileSystemProtocolNfs({
  /// Represents the mount options that are available for DataSync to access an NFS location. See below.
  required final pulumi.Input<FsxOpenZfsFileSystemProtocolNfsMountOptions>
  mountOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountOptions':
          pulumi.Input.mapInputValue<
            FsxOpenZfsFileSystemProtocolNfsMountOptions,
            Map<String, dynamic>
          >(mountOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountOptions: pulumi.decodeObjectInput(
        map['mountOptions'],
        FsxOpenZfsFileSystemProtocolNfsMountOptions.fromMap,
      ),
    );
  }
}
