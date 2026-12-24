// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_fsx_ontap_file_system_protocol_nfs_mount_options.dart';

class const LocationFsxOntapFileSystemProtocolNfs({
  /// Mount options that are available for DataSync to access an NFS location. See NFS Mount Options below.
  required final pulumi.Input<LocationFsxOntapFileSystemProtocolNfsMountOptions>
  mountOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mountOptions':
          pulumi.Input.mapInputValue<
            LocationFsxOntapFileSystemProtocolNfsMountOptions,
            Map<String, dynamic>
          >(mountOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mountOptions: pulumi.decodeObjectInput(
        map['mountOptions'],
        LocationFsxOntapFileSystemProtocolNfsMountOptions.fromMap,
      ),
    );
  }
}
